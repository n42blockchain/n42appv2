package main

import (
	"encoding/json"
	"github.com/n42/n42appv2/backend/swap/models"
	"net/http/httptest"
	"testing"
)

func TestCatalogOnly(t *testing.T) {
	router := catalogRouter()
	for _, tc := range []struct {
		method, path string
		status       int
		count        int
	}{
		{"GET", "/v1/dex/tokens?chain=SOL", 200, 3},
		{"GET", "/v1/dex/tokens?chain=sol&q=usdc", 200, 1},
		{"GET", "/v1/dex/tokens?chain=SOL&q=no-such-token", 200, 0},
		{"GET", "/v1/dex/tokens", 400, 0},
		{"POST", "/v1/dex/quote", 404, 0},
		{"POST", "/v1/dex/commit", 404, 0},
		{"GET", "/v1/dex/history", 404, 0},
	} {
		w := httptest.NewRecorder()
		router.ServeHTTP(w, httptest.NewRequest(tc.method, tc.path, nil))
		if w.Code != tc.status {
			t.Errorf("%s: %d", tc.path, w.Code)
		}
		if tc.status == 200 {
			var body struct {
				Code int
				Data []models.TokenInfo
			}
			if json.Unmarshal(w.Body.Bytes(), &body) != nil || body.Code != 200 || body.Data == nil || len(body.Data) != tc.count {
				t.Errorf("%s: %s", tc.path, w.Body)
			}
		}
	}
}
