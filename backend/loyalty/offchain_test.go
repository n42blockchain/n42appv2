//go:build integration

package main

import (
	"bytes"
	"encoding/json"
	"net/http/httptest"
	"os"
	"sync"
	"testing"

	"github.com/ethereum/go-ethereum/accounts"
	"github.com/ethereum/go-ethereum/common/hexutil"
	"github.com/ethereum/go-ethereum/crypto"
)

func TestLocalOffchain(t *testing.T) {
	db, err := newOffchainStore(os.Getenv("TEST_OFFCHAIN_DSN"))
	if err != nil {
		t.Fatal(err)
	}
	defer db.Close()
	router := offchainRouter(db)
	key, err := crypto.GenerateKey()
	if err != nil {
		t.Fatal(err)
	}
	wallet := crypto.PubkeyToAddress(key.PublicKey).Hex()
	send := func(path string, body map[string]string, token string) (int, []byte) {
		method := "GET"
		if body != nil {
			method = "POST"
		}
		b, _ := json.Marshal(body)
		req := httptest.NewRequest(method, "/loyalty/v1/"+path, bytes.NewReader(b))
		req.Header.Set("Content-Type", "application/json")
		if token != "" {
			req.Header.Set("Authorization", "Bearer "+token)
		}
		w := httptest.NewRecorder()
		router.ServeHTTP(w, req)
		return w.Code, w.Body.Bytes()
	}
	call := func(path string, body map[string]string, token string, want int) json.RawMessage {
		t.Helper()
		status, b := send(path, body, token)
		if status != want {
			t.Fatalf("%s: got %d want %d", path, status, want)
		}
		var reply struct{ Data json.RawMessage }
		if err := json.Unmarshal(b, &reply); err != nil {
			t.Fatal(err)
		}
		return reply.Data
	}
	addr := map[string]string{"wallet": wallet}
	call("tasks?wallet="+wallet, nil, "", 401)
	var challenge struct{ Nonce string }
	if json.Unmarshal(call("auth/challenge", addr, "", 200), &challenge) != nil || len(challenge.Nonce) != 64 {
		t.Fatal("nonce")
	}
	sig, err := crypto.Sign(accounts.TextHash([]byte(loginMessage(wallet, challenge.Nonce))), key)
	if err != nil {
		t.Fatal(err)
	}
	proof := map[string]string{"wallet": wallet, "nonce": challenge.Nonce, "signature": hexutil.Encode(sig)}
	var session struct{ Token string }
	if json.Unmarshal(call("auth/verify", proof, "", 200), &session) != nil || session.Token == "" {
		t.Fatal("session")
	}
	token := session.Token
	call("auth/verify", proof, "", 401)
	call("account?wallet="+testWallet, nil, token, 401)
	var wg sync.WaitGroup
	codes := make(chan int, 8)
	for range 8 {
		wg.Go(func() { status, _ := send("check-in", addr, token); codes <- status })
	}
	wg.Wait()
	close(codes)
	success := 0
	for code := range codes {
		if code == 200 {
			success++
		} else if code != 409 {
			t.Fatalf("check-in %d", code)
		}
	}
	if success != 1 {
		t.Fatal(success)
	}
	var balance struct {
		Points int    `json:"available_points"`
		Ledger string `json:"ledger"`
	}
	if json.Unmarshal(call("account?wallet="+wallet, nil, token, 200), &balance) != nil || balance.Points != 10 || balance.Ledger != "offchain" {
		t.Fatal("invalid balance")
	}
	var history []historyRecord
	if json.Unmarshal(call("history?wallet="+wallet, nil, token, 200), &history) != nil || len(history) != 1 || history[0].TxHash != "" {
		t.Fatal("unexpected history")
	}
	for _, p := range []string{"tasks", "leaderboard", "rewards", "referral/list"} {
		call(p+"?wallet="+wallet, nil, token, 200)
	}
	if code, _ := send("internal/award-task", addr, token); code != 404 {
		t.Fatal("internal route enabled")
	}
	// A sandbox-only route. Normal production builds must not expose it.
	request := map[string]string{"wallet": wallet, "request_id": randomHex(), "action": "reserve"}
	if code, _ := send("preview", request, token); code != 404 {
		t.Fatal("preview exposed by default")
	}
	mountPreview(router, db)
	call("preview", request, "", 401)
	request["wallet"] = testWallet
	call("preview", request, token, 401)
	request["wallet"] = wallet
	call("preview", request, token, 409) // no active reward
	if _, err := db.db.Exec("INSERT INTO loyalty_rewards(id,name,points_cost) VALUES ('ai-preview','Preview',7)"); err != nil {
		t.Fatal(err)
	}
	parallel := func() {
		codes := make(chan int, 8)
		for range 8 {
			wg.Go(func() { status, _ := send("preview", request, token); codes <- status })
		}
		wg.Wait()
		close(codes)
		for status := range codes {
			if status != 200 {
				t.Fatal(status)
			}
		}
	}
	verifyBalance := func(want int, n int) {
		t.Helper()
		if json.Unmarshal(call("account?wallet="+wallet, nil, token, 200), &balance) != nil || balance.Points != want {
			t.Fatal(balance)
		}
		if json.Unmarshal(call("history?wallet="+wallet, nil, token, 200), &history) != nil || len(history) != n {
			t.Fatal("incorrect ledger length")
		}
	}
	parallel()
	verifyBalance(3, 2)
	other := map[string]string{"wallet": wallet, "request_id": randomHex(), "action": "reserve"}
	call("preview", other, token, 409)
	request["action"] = "cancel"
	parallel()
	verifyBalance(10, 3)
	request["action"] = "reserve"
	call("preview", request, token, 409)
	call("preview", other, token, 200)
	other["action"] = "consume"
	call("preview", other, token, 200)
	call("preview", other, token, 200)
	other["action"] = "cancel"
	call("preview", other, token, 409)
	verifyBalance(3, 4)
	call("auth/logout", addr, token, 200)
	call("account?wallet="+wallet, nil, token, 401)
}
