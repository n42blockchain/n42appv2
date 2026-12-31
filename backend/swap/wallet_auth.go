package main

import (
	"crypto/rand"
	"crypto/sha256"
	"encoding/hex"
	"strings"
	"sync"
	"time"

	"github.com/ethereum/go-ethereum/accounts"
	"github.com/ethereum/go-ethereum/common"
	"github.com/ethereum/go-ethereum/common/hexutil"
	"github.com/ethereum/go-ethereum/crypto"
	"github.com/gin-gonic/gin"
	"github.com/n42/n42appv2/backend/swap/models"
)

type grant struct {
	wallet string
	until  time.Time
}

// Single gateway instance. Restart invalidates all proofs, never order data.
type walletAuth struct {
	mu                   sync.Mutex
	now                  func() time.Time
	challenges, sessions map[[32]byte]grant
}

func newWalletAuth() *walletAuth {
	return &walletAuth{now: time.Now, challenges: make(map[[32]byte]grant), sessions: make(map[[32]byte]grant)}
}
func swapMessage(wallet, nonce string) string {
	return "N42 Wallet | api.n42.world\nSign in to Swap only. No transaction or asset approval.\nWallet: " + strings.ToLower(wallet) + "\nNonce: " + nonce
}
func secret() string {
	var data [32]byte
	rand.Read(data[:])
	return hex.EncodeToString(data[:])
}
func (a *walletAuth) register(g *gin.RouterGroup) {
	g.POST("/auth/challenge", a.challenge)
	g.POST("/auth/verify", a.verify)
	g.Use(a.authorize)
	g.POST("/auth/logout", func(c *gin.Context) { c.JSON(200, models.OK(true)) })
}
func (a *walletAuth) challenge(c *gin.Context) {
	var input struct{ Wallet common.Address }
	if c.ShouldBindJSON(&input) != nil || input.Wallet == (common.Address{}) {
		c.JSON(400, models.Fail("invalid wallet"))
		return
	}
	nonce := secret()
	a.mu.Lock()
	now := a.now()
	for _, table := range []map[[32]byte]grant{a.challenges, a.sessions} {
		for k, v := range table {
			if !now.Before(v.until) {
				delete(table, k)
			}
		}
	}
	if len(a.challenges)+len(a.sessions) >= 4096 {
		a.mu.Unlock()
		c.JSON(429, models.Fail("retry later"))
		return
	}
	a.challenges[sha256.Sum256([]byte(nonce))] = grant{input.Wallet.Hex(), now.Add(2 * time.Minute)}
	a.mu.Unlock()
	c.JSON(200, models.OK(gin.H{"nonce": nonce}))
}
func (a *walletAuth) verify(c *gin.Context) {
	var input struct {
		Wallet           common.Address
		Signature, Nonce string
	}
	if c.ShouldBindJSON(&input) != nil || len(input.Nonce) != 64 {
		c.JSON(400, models.Fail("invalid proof"))
		return
	}
	sig, err := hexutil.Decode(input.Signature)
	if err != nil || len(sig) != crypto.SignatureLength {
		c.JSON(400, models.Fail("invalid proof"))
		return
	}
	if sig[64] == 27 || sig[64] == 28 {
		sig[64] -= 27
	}
	pub, err := crypto.SigToPub(accounts.TextHash([]byte(swapMessage(input.Wallet.Hex(), input.Nonce))), sig)
	if err != nil || crypto.PubkeyToAddress(*pub) != input.Wallet {
		c.JSON(401, models.Fail("unauthorized"))
		return
	}
	key := sha256.Sum256([]byte(input.Nonce))
	token := secret()
	a.mu.Lock()
	saved := a.challenges[key]
	now := a.now()
	if saved.wallet != input.Wallet.Hex() || !now.Before(saved.until) {
		a.mu.Unlock()
		c.JSON(401, models.Fail("unauthorized"))
		return
	}
	delete(a.challenges, key)
	a.sessions[sha256.Sum256([]byte(token))] = grant{saved.wallet, now.Add(15 * time.Minute)}
	a.mu.Unlock()
	c.JSON(200, models.OK(gin.H{"token": token, "expires_in": 900}))
}
func (a *walletAuth) authorize(c *gin.Context) {
	token, ok := strings.CutPrefix(c.GetHeader("Authorization"), "Bearer ")
	if !ok || len(token) != 64 {
		c.AbortWithStatusJSON(401, models.Fail("unauthorized"))
		return
	}
	key := sha256.Sum256([]byte(token))
	a.mu.Lock()
	entry := a.sessions[key]
	valid := a.now().Before(entry.until)
	if !valid || strings.HasSuffix(c.FullPath(), "/auth/logout") {
		delete(a.sessions, key)
	}
	a.mu.Unlock()
	if !valid {
		c.AbortWithStatusJSON(401, models.Fail("unauthorized"))
		return
	}
	c.Set("wallet", entry.wallet)
	c.Next()
}
