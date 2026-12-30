//go:build integration

package main

import (
	"encoding/json"
	"fmt"
	"net/http"
	"net/http/httptest"
	"net/url"
	"os"
	"strings"
	"testing"
)

// Run via integration.sh with disposable Postgres and Anvil instances.
func TestLocalCheckIn(t *testing.T) {
	for _, name := range []string{"TEST_RPC", "TEST_DSN"} {
		u, err := url.Parse(os.Getenv(name))
		if err != nil || u.Hostname() != "127.0.0.1" || u.Port() == "" {
			t.Fatal("run integration.sh with disposable loopback services")
		}
	}
	auth := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Header.Get("UUID") != "test" || r.Header.Get("Token") != "local" {
			w.WriteHeader(401)
			return
		}
		fmt.Fprintf(w, `{"code":200,"data":{"uuid":"test","wallet_address":"%s"}}`, testWallet)
	}))
	defer auth.Close()
	db, err := newPostgresStore(os.Getenv("TEST_DSN"))
	if err != nil {
		t.Fatal(err)
	}
	defer db.Close()
	chain, err := newContractChain(t.Context(), os.Getenv("TEST_RPC"), os.Getenv("TEST_CONTRACT"), os.Getenv("TEST_OPERATOR"))
	if err != nil {
		t.Fatal(err)
	}
	defer chain.Close()
	if chain.chainID.Int64() != 31337 {
		t.Fatal("expected local chain")
	}
	router := newHandler(chain, db, newRemoteAuthVerifier(auth.URL), "internal").router()
	request := func(path, wallet, token string, want int) json.RawMessage {
		t.Helper()
		req := httptest.NewRequest("GET", "/loyalty/v1/"+path+"?wallet="+wallet, nil)
		if path == "check-in" {
			req = httptest.NewRequest("POST", "/loyalty/v1/check-in", strings.NewReader(`{"wallet":"`+wallet+`"}`))
			req.Header.Set("Content-Type", "application/json")
		}
		req.Header.Set("UUID", "test")
		req.Header.Set("Token", token)
		w := httptest.NewRecorder()
		router.ServeHTTP(w, req)
		if w.Code != want {
			t.Fatalf("%s: got %d want %d", path, w.Code, want)
		}
		var body struct{ Data json.RawMessage }
		if err := json.Unmarshal(w.Body.Bytes(), &body); err != nil {
			t.Fatal(err)
		}
		return body.Data
	}
	request("tasks", testWallet, "", 401)
	request("check-in", "0x2222222222222222222222222222222222222222", "local", 401)
	for _, path := range []string{"history", "referral/list", "leaderboard"} {
		if string(request(path, testWallet, "local", 200)) != "[]" {
			t.Errorf("%s should return an empty array", path)
		}
	}
	var tasks []taskRecord
	if json.Unmarshal(request("tasks", testWallet, "local", 200), &tasks) != nil || len(tasks) == 0 {
		t.Fatal("missing tasks")
	}
	var award struct {
		Points int    `json:"points_earned"`
		Hash   string `json:"tx_hash"`
	}
	if json.Unmarshal(request("check-in", testWallet, "local", 200), &award) != nil || award.Points != 10 || len(award.Hash) != 66 {
		t.Fatal("missing receipt")
	}
	request("check-in", testWallet, "local", 409)
	if json.Unmarshal(request("tasks", testWallet, "local", 200), &tasks) != nil {
		t.Fatal("invalid tasks")
	}
	completed := false
	for _, task := range tasks {
		if task.ID == "daily-checkin" && task.Status == "completed" && task.Points == 10 {
			completed = true
		}
	}
	if !completed {
		t.Fatal("daily task not completed")
	}
	var account struct {
		Points int `json:"available_points"`
	}
	if json.Unmarshal(request("account", testWallet, "local", 200), &account) != nil || account.Points != 10 {
		t.Fatal("incorrect balance")
	}
	var history []historyRecord
	if json.Unmarshal(request("history", testWallet, "local", 200), &history) != nil || len(history) != 1 || history[0].TxHash != award.Hash {
		t.Fatal("history mismatch")
	}
	for _, path := range []string{"leaderboard", "referral/list", "rewards"} {
		request(path, testWallet, "local", 200)
	}
}
