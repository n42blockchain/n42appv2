package main

import (
	"context"
	"database/sql"
	"errors"
	"math/big"
	"net/http"
	"strings"
	"time"

	"github.com/ethereum/go-ethereum/common"
	"github.com/ethereum/go-ethereum/common/hexutil"
	"github.com/ethereum/go-ethereum/core/types"
	"github.com/ethereum/go-ethereum/ethclient"
	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
	"github.com/lib/pq"
	"github.com/n42/n42appv2/backend/swap/db"
	"github.com/n42/n42appv2/backend/swap/handlers"
	"github.com/n42/n42appv2/backend/swap/models"
	"github.com/n42/n42appv2/backend/swap/services"
)

const weth = "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
const usdc = "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"

type ethBackend struct {
	rpc     *ethclient.Client
	adapter *services.UniswapAdapter
}

func quoteFresh(o *db.Order, now int64) bool {
	return o.Status == 0 && now >= o.CreatedAt && now-o.CreatedAt < 30
}

func ethRouter(store *db.DB, backend *ethBackend, chainID int64) *gin.Engine {
	r := gin.New()
	r.Use(gin.Recovery(), corsMiddleware(), func(c *gin.Context) {
		c.Header("Cache-Control", "no-store")
		c.Request.Body = http.MaxBytesReader(c.Writer, c.Request.Body, 4096)
		c.Next()
	})
	r.GET("/health", func(c *gin.Context) { c.Status(200) })
	g := r.Group("/v2/dex")
	newWalletAuth().register(g)
	history := handlers.NewHistoryHandler(store)
	g.GET("/history", func(c *gin.Context) {
		q := c.Request.URL.Query()
		q.Set("user", c.GetString("wallet"))
		c.Request.URL.RawQuery = q.Encode()
		history.GetHistory(c)
	})
	g.POST("/quote", func(c *gin.Context) {
		var req models.QuoteReq
		if c.ShouldBindJSON(&req) != nil || req.Chain != "ETH" || req.SlippageBps < 1 || req.SlippageBps > 100 || len(req.AmountIn) > 78 {
			c.JSON(400, models.Fail("invalid ETH quote"))
			return
		}
		wallet := c.GetString("wallet")
		if !strings.EqualFold(req.UserAddr, wallet) {
			c.JSON(403, models.Fail("wallet mismatch"))
			return
		}
		req.UserAddr = wallet
		req.TokenIn, req.TokenOut = strings.ToLower(req.TokenIn), strings.ToLower(req.TokenOut)
		symbols := map[string]string{weth: "WETH", usdc: "USDC"}
		n, ok := new(big.Int).SetString(req.AmountIn, 10)
		if !ok || n.Sign() <= 0 || n.BitLen() > 256 || n.String() != req.AmountIn || req.TokenIn == req.TokenOut || symbols[req.TokenIn] == "" || symbols[req.TokenOut] == "" {
			c.JSON(400, models.Fail("invalid pair or amount"))
			return
		}
		req.AmountInWei = n
		ctx, cancel := context.WithTimeout(c.Request.Context(), 12*time.Second)
		defer cancel()
		resp, err := backend.adapter.Quote(ctx, req)
		if err != nil || resp.AmountOutWei.Sign() <= 0 {
			c.JSON(502, models.Fail("quote unavailable"))
			return
		}
		resp.OrderID = "eth_" + uuid.NewString()
		resp.TokenInSymbol, resp.TokenOutSymbol = symbols[req.TokenIn], symbols[req.TokenOut]
		resp.AmountOutRaw = resp.AmountOutWei.String()
		if req.TokenOut == usdc {
			resp.AmountOut = new(big.Rat).SetFrac(resp.AmountOutWei, big.NewInt(1000000)).FloatString(6)
		}
		order := db.Order{OrderID: resp.OrderID, UserUUID: wallet, TokenIn: req.TokenIn, TokenOut: req.TokenOut, SymbolIn: resp.TokenInSymbol, SymbolOut: resp.TokenOutSymbol, AmountIn: req.AmountIn, AmountOut: resp.AmountOut, SwapData: resp.Calldata, CreatedAt: time.Now().Unix()}
		if store.SaveWalletQuote(order) != nil {
			c.JSON(503, models.Fail("storage unavailable"))
			return
		}
		c.JSON(200, models.OK(resp))
	})
	load := func(c *gin.Context, id string) *db.Order {
		o, err := store.GetOrder(id)
		if err != nil && !errors.Is(err, sql.ErrNoRows) {
			c.JSON(503, models.Fail("storage unavailable"))
			return nil
		}
		if o == nil || o.UserUUID != c.GetString("wallet") || o.SwapData == "" {
			c.JSON(404, models.Fail("order not found"))
			return nil
		}
		return o
	}
	g.GET("/preflight", func(c *gin.Context) {
		o := load(c, c.Query("order_id"))
		if o == nil {
			return
		}
		if !quoteFresh(o, time.Now().Unix()) {
			c.JSON(409, models.Fail("refresh quote"))
			return
		}
		c.JSON(200, models.OK(true))
	})
	// Broadcast may finish after quote expiry. Never ask a wallet to resend.
	g.POST("/commit", func(c *gin.Context) {
		var input struct {
			OrderID string      `json:"order_id"`
			Hash    common.Hash `json:"tx_hash"`
		}
		if c.ShouldBindJSON(&input) != nil || input.Hash == (common.Hash{}) {
			c.JSON(400, models.Fail("invalid submission"))
			return
		}
		o := load(c, input.OrderID)
		if o == nil {
			return
		}
		if o.Status == 0 {
			ctx, cancel := context.WithTimeout(c.Request.Context(), 6*time.Second)
			defer cancel()
			tx, _, err := backend.rpc.TransactionByHash(ctx, input.Hash)
			if err != nil {
				c.JSON(503, models.Fail("transaction not yet verified"))
				return
			}
			if !matchesQuote(tx, input.Hash, o, chainID) {
				c.JSON(409, models.Fail("transaction mismatch"))
				return
			}
			err = store.UpdateTxHash(o.OrderID, input.Hash.Hex())
			var pg *pq.Error
			if errors.As(err, &pg) && pg.Code == "23505" {
				c.JSON(409, models.Fail("transaction already recorded"))
				return
			}
			if err != nil && !errors.Is(err, db.ErrAlreadyCommitted) {
				c.JSON(503, models.Fail("storage unavailable"))
				return
			}
			if err == nil {
				c.JSON(200, models.OK(true))
				return
			}
			o = load(c, input.OrderID)
			if o == nil {
				return
			}
		}
		if o.TxHash != input.Hash.Hex() {
			c.JSON(409, models.Fail("order already committed"))
			return
		}
		c.JSON(200, models.OK(true))
	})
	return r
}

func matchesQuote(tx *types.Transaction, hash common.Hash, o *db.Order, chainID int64) bool {
	id := big.NewInt(chainID)
	if tx == nil || tx.Hash() != hash || tx.ChainId().Cmp(id) != 0 || tx.To() == nil || *tx.To() != common.HexToAddress("0x68b3465833fb72A70ecDF485E0e4C7bD8665Fc45") || tx.Value().Sign() != 0 || hexutil.Encode(tx.Data()) != o.SwapData {
		return false
	}
	sender, err := types.Sender(types.LatestSignerForChainID(id), tx)
	return err == nil && sender.Hex() == o.UserUUID
}
