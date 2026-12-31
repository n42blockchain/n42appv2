package main

import (
	"bytes"
	"encoding/json"
	"net/http/httptest"
	"testing"
	"time"

	"github.com/ethereum/go-ethereum/accounts"
	"github.com/ethereum/go-ethereum/common/hexutil"
	"github.com/ethereum/go-ethereum/crypto"
	"github.com/gin-gonic/gin"
)

func TestSwapSession(t *testing.T) {
	r := gin.New()
	auth := newWalletAuth()
	now := time.Now()
	auth.now = func() time.Time { return now }
	group := r.Group("/v2")
	auth.register(group)
	group.GET("/me", func(c *gin.Context) { c.JSON(200, gin.H{"owner": c.GetString("wallet")}) })
	key, _ := crypto.GenerateKey()
	addr := crypto.PubkeyToAddress(key.PublicKey).Hex()
	call := func(method, path, token string, body any, status int) map[string]any {
		data, _ := json.Marshal(body)
		req := httptest.NewRequest(method, "/v2/"+path, bytes.NewReader(data))
		if token != "" {
			req.Header.Set("Authorization", "Bearer "+token)
		}
		w := httptest.NewRecorder()
		r.ServeHTTP(w, req)
		if w.Code != status {
			t.Fatalf("%s = %d, want %d", path, w.Code, status)
		}
		var reply map[string]any
		json.Unmarshal(w.Body.Bytes(), &reply)
		return reply
	}
	call("GET", "me", "", nil, 401)
	login := func(expired bool) string {
		nonce := call("POST", "auth/challenge", "", gin.H{"wallet": addr}, 200)["data"].(map[string]any)["nonce"].(string)
		proof := func(msg string) gin.H {
			sig, _ := crypto.Sign(accounts.TextHash([]byte(msg)), key)
			sig[64] += 27
			return gin.H{"nonce": nonce, "wallet": addr, "signature": hexutil.Encode(sig)}
		}
		call("POST", "auth/verify", "", proof("other domain"), 401)
		body := proof(swapMessage(addr, nonce))
		if expired {
			now = now.Add(3 * time.Minute)
			call("POST", "auth/verify", "", body, 401)
			return ""
		}
		token := call("POST", "auth/verify", "", body, 200)["data"].(map[string]any)["token"].(string)
		call("POST", "auth/verify", "", body, 401)
		return token
	}
	login(true)
	token := login(false)
	if call("GET", "me", token, nil, 200)["owner"] != addr {
		t.Fatal("wrong wallet")
	}
	call("POST", "auth/logout", token, nil, 200)
	call("GET", "me", token, nil, 401)
	token = login(false)
	now = now.Add(16 * time.Minute)
	call("GET", "me", token, nil, 401)
}
