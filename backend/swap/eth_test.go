package main

import (
	"github.com/n42/n42appv2/backend/swap/db"
	"net/http/httptest"
	"testing"
	"time"
)

func TestEthRequiresProof(t *testing.T) {
	r := ethRouter(nil, nil, 1)
	for method, path := range map[string]string{"POST": "quote", "GET": "history"} {
		w := httptest.NewRecorder()
		r.ServeHTTP(w, httptest.NewRequest(method, "/v2/dex/"+path, nil))
		if w.Code != 401 {
			t.Fatal(path, w.Code)
		}
	}
}
func TestPreflight(t *testing.T) {
	now := time.Now().Unix()
	o := &db.Order{CreatedAt: now}
	if !quoteFresh(o, now+29) || quoteFresh(o, now+30) || quoteFresh(o, now-1) {
		t.Fatal("quote TTL")
	}
	o.Status = 1
	if quoteFresh(o, now) {
		t.Fatal("already submitted")
	}
}
