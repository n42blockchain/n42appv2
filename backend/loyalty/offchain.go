package main

import (
	"context"
	"crypto/rand"
	"crypto/sha256"
	"database/sql"
	"encoding/hex"
	"errors"
	"net/http"
	"net/url"
	"strings"

	"github.com/ethereum/go-ethereum/accounts"
	"github.com/ethereum/go-ethereum/common"
	"github.com/ethereum/go-ethereum/common/hexutil"
	"github.com/ethereum/go-ethereum/crypto"
	"github.com/gin-gonic/gin"
)

const ledgerName = "n42_loyalty_offchain"

func newOffchainStore(dsn string) (*postgresStore, error) {
	u, err := url.Parse(dsn)
	if err != nil || u.Path != "/"+ledgerName || (u.Scheme != "postgres" && u.Scheme != "postgresql") {
		return nil, errors.New("expected dedicated offchain postgres URL with sslmode")
	}
	s, err := newPostgresStore(dsn)
	if err != nil {
		return nil, err
	}
	_, err = s.db.Exec(`CREATE TABLE IF NOT EXISTS loyalty_sessions(
 nonce text PRIMARY KEY, wallet text NOT NULL, token_hash bytea UNIQUE, expires timestamptz NOT NULL);
 CREATE INDEX IF NOT EXISTS loyalty_sessions_expiry ON loyalty_sessions(expires);`)
	if err != nil {
		s.Close()
		return nil, err
	}
	return s, nil
}

func offchainRouter(db *postgresStore) *gin.Engine {
	h := &handler{store: db, ledger: db}
	return h.router()
}

func loginMessage(wallet, nonce string) string {
	return "N42 Wallet | api.n42.world\nSign in to off-chain points only. No transaction or asset approval.\nWallet: " + strings.ToLower(wallet) + "\nNonce: " + nonce
}

func randomHex() string {
	var b [32]byte
	rand.Read(b[:])
	return hex.EncodeToString(b[:])
}

func (h *handler) challenge(c *gin.Context) {
	var input struct{ Wallet string }
	if c.ShouldBindJSON(&input) != nil || !common.IsHexAddress(input.Wallet) || common.HexToAddress(input.Wallet) == (common.Address{}) {
		c.JSON(400, errorEnvelope("invalid wallet"))
		return
	}
	nonce := randomHex()
	_, err := h.ledger.db.ExecContext(c.Request.Context(), `WITH expired AS (DELETE FROM loyalty_sessions WHERE expires<=now())
 INSERT INTO loyalty_sessions(nonce,wallet,expires) VALUES($1,$2,now()+interval '2 minutes')`, nonce, common.HexToAddress(input.Wallet).Hex())
	if err != nil {
		h.serverError(c, err)
		return
	}
	c.JSON(200, envelope(gin.H{"nonce": nonce}))
}

func (h *handler) verifyProof(c *gin.Context) {
	var input struct{ Wallet, Nonce, Signature string }
	if c.ShouldBindJSON(&input) != nil || !common.IsHexAddress(input.Wallet) || len(input.Nonce) != 64 {
		c.JSON(400, errorEnvelope("invalid proof"))
		return
	}
	wallet := common.HexToAddress(input.Wallet)
	sig, err := hexutil.Decode(input.Signature)
	if err != nil || len(sig) != crypto.SignatureLength {
		c.JSON(400, errorEnvelope("invalid signature"))
		return
	}
	if sig[64] == 27 || sig[64] == 28 {
		sig[64] -= 27
	}
	pub, err := crypto.SigToPub(accounts.TextHash([]byte(loginMessage(wallet.Hex(), input.Nonce))), sig)
	if err != nil || crypto.PubkeyToAddress(*pub) != wallet {
		c.JSON(401, errorEnvelope("unauthorized"))
		return
	}
	token := randomHex()
	hash := sha256.Sum256([]byte(token))
	result, err := h.ledger.db.ExecContext(c.Request.Context(), `UPDATE loyalty_sessions SET token_hash=$1,expires=now()+interval '15 minutes'
 WHERE nonce=$2 AND wallet=$3 AND token_hash IS NULL AND expires>now()`, hash[:], input.Nonce, wallet.Hex())
	if err != nil {
		h.serverError(c, err)
		return
	}
	if n, _ := result.RowsAffected(); n != 1 {
		c.JSON(401, errorEnvelope("unauthorized"))
		return
	}
	c.JSON(200, envelope(gin.H{"token": token, "expires_in": 900, "ledger": "offchain"}))
}

func sessionHash(c *gin.Context) []byte {
	token, ok := strings.CutPrefix(c.GetHeader("Authorization"), "Bearer ")
	if !ok || len(token) != 64 {
		return nil
	}
	hash := sha256.Sum256([]byte(token))
	return hash[:]
}

func (h *handler) logout(c *gin.Context) {
	_, err := h.ledger.db.ExecContext(c.Request.Context(), "DELETE FROM loyalty_sessions WHERE token_hash=$1", sessionHash(c))
	if err != nil {
		h.serverError(c, err)
		return
	}
	c.JSON(http.StatusOK, envelope(gin.H{}))
}

func (s *postgresStore) checkInOffchain(ctx context.Context, wallet string) (int64, error) {
	// PostgreSQL supplies both the UTC day and the timestamp. The unique
	// request ID gates the balance update in the very same statement.
	var points int64
	err := s.db.QueryRowContext(ctx, `WITH input AS (
 SELECT 'daily:'||$1::text||':'||to_char(now() AT TIME ZONE 'UTC','YYYY-MM-DD') AS key,points
 FROM loyalty_tasks WHERE id='daily-checkin' AND active
 ), earned AS (
 INSERT INTO loyalty_history(id,wallet,action,points,description,tx_hash,request_id)
 SELECT key,$1,'earn',points,'Daily check-in','',key FROM input
 ON CONFLICT (request_id) DO NOTHING RETURNING points
 ), balance AS (
 INSERT INTO loyalty_accounts(wallet,available,total_earned,total_spent)
 SELECT $1,points,points,0 FROM earned
 ON CONFLICT(wallet) DO UPDATE SET available=loyalty_accounts.available+EXCLUDED.available,
 total_earned=loyalty_accounts.total_earned+EXCLUDED.total_earned,updated_at=now()
 )
 SELECT COALESCE((SELECT points FROM earned),0) FROM input`, wallet).Scan(&points)
	return points, err
}

func (h *handler) ledgerAccount(c *gin.Context, wallet string) {
	var available, earned, spent int64
	err := h.ledger.db.QueryRowContext(c.Request.Context(), `SELECT available,total_earned,total_spent FROM loyalty_accounts WHERE wallet=$1`, wallet).Scan(&available, &earned, &spent)
	if err != nil && !errors.Is(err, sql.ErrNoRows) {
		h.serverError(c, err)
		return
	}
	c.JSON(200, envelope(gin.H{"ledger": "offchain", "wallet_address": wallet, "available_points": available, "total_points": earned, "used_points": spent, "tier": tierFor(earned), "tier_progress": tierProgress(earned), "next_tier_points": nextTierPoints(earned)}))
}
