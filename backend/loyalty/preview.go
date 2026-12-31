//go:build integration

package main

import (
	"database/sql"
	"encoding/hex"
	"errors"

	"github.com/gin-gonic/gin"
)

// Only mounted by the isolated integration harness. No model call or production reward.
func mountPreview(r *gin.Engine, s *postgresStore) {
	h := handler{ledger: s}
	r.POST("/loyalty/v1/preview", func(c *gin.Context) {
		var req struct {
			Wallet string
			Action string
			ID     string `json:"request_id"`
		}
		if c.ShouldBindJSON(&req) != nil || len(req.ID) != 64 {
			c.JSON(400, errorEnvelope("invalid request"))
			return
		}
		raw, err := hex.DecodeString(req.ID)
		if err != nil || hex.EncodeToString(raw) != req.ID {
			c.JSON(400, errorEnvelope("invalid request"))
			return
		}
		address, ok := h.authorizeWallet(c, req.Wallet)
		if !ok {
			return
		}
		wallet := address.Hex()
		ctx := c.Request.Context()
		tx, err := s.db.BeginTx(ctx, nil)
		if err != nil {
			c.JSON(503, errorEnvelope("storage unavailable"))
			return
		}
		defer tx.Rollback()
		var available int64
		if err = tx.QueryRowContext(ctx, "SELECT available FROM loyalty_accounts WHERE wallet=$1 FOR UPDATE", wallet).Scan(&available); err != nil {
			if errors.Is(err, sql.ErrNoRows) {
				c.JSON(409, errorEnvelope("unavailable reward or invalid transition"))
			} else {
				c.JSON(503, errorEnvelope("storage unavailable"))
			}
			return
		}
		key := "preview:" + wallet + ":" + req.ID
		var state string
		var price int64
		err = tx.QueryRowContext(ctx, "SELECT action,-points FROM loyalty_history WHERE request_id=$1", key).Scan(&state, &price)
		if err != nil && !errors.Is(err, sql.ErrNoRows) {
			c.JSON(503, errorEnvelope("storage unavailable"))
			return
		}
		var delta int64
		switch req.Action {
		case "reserve":
			if state == "" {
				err = tx.QueryRowContext(ctx, "SELECT points_cost FROM loyalty_rewards WHERE id='ai-preview' AND active FOR SHARE").Scan(&price)
				if errors.Is(err, sql.ErrNoRows) || price > available {
					c.JSON(409, errorEnvelope("unavailable reward or invalid transition"))
					return
				}
				if err != nil {
					c.JSON(503, errorEnvelope("storage unavailable"))
					return
				}
				delta = -price
				state = "reserved"
			} else if state != "reserved" {
				c.JSON(409, errorEnvelope("unavailable reward or invalid transition"))
				return
			}
		case "consume", "cancel":
			next := "consumed"
			if req.Action == "cancel" {
				next = "cancelled"
			}
			if state == "reserved" {
				if next == "cancelled" {
					delta = price
				}
				_, err = tx.ExecContext(ctx, "UPDATE loyalty_history SET action=$2 WHERE request_id=$1", key, next)
				if err != nil {
					c.JSON(503, errorEnvelope("storage unavailable"))
					return
				}
				state = next
				key += ":refund"
			} else if state != next {
				c.JSON(409, errorEnvelope("unavailable reward or invalid transition"))
				return
			}
		default:
			c.JSON(400, errorEnvelope("invalid request"))
			return
		}
		if delta != 0 {
			action := "reserved"
			if delta > 0 {
				action = "refund"
			}
			_, err = tx.ExecContext(ctx, "INSERT INTO loyalty_history(id,wallet,action,points,description,tx_hash,request_id) VALUES($1,$2,$3,$4,'Sandbox preview','',$1)", key, wallet, action, delta)
			if err != nil {
				c.JSON(503, errorEnvelope("storage unavailable"))
				return
			}
			_, err = tx.ExecContext(ctx, "UPDATE loyalty_accounts SET available=available+$2,total_spent=total_spent-$2,updated_at=now() WHERE wallet=$1", wallet, delta)
			if err != nil {
				c.JSON(503, errorEnvelope("storage unavailable"))
				return
			}
		}
		if tx.Commit() != nil {
			c.JSON(503, errorEnvelope("storage unavailable"))
			return
		}
		c.JSON(200, envelope(gin.H{"state": state, "cost": price}))
	})
}
