package monitor

import (
	"context"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"testing"

	"github.com/ethereum/go-ethereum/common"
	"github.com/n42/n42appv2/backend/swap/models"
)

func TestReceiptEvidence(t *testing.T) {
	hash := common.HexToHash("0x1").Hex()
	var result any
	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		var request struct {
			ID     int
			Method string
			Params []string
		}
		if err := json.NewDecoder(r.Body).Decode(&request); err != nil || request.Method != "eth_getTransactionReceipt" || len(request.Params) != 1 || request.Params[0] != hash {
			t.Error("invalid receipt query")
		}
		w.Header().Set("Content-Type", "application/json")
		json.NewEncoder(w).Encode(map[string]any{"jsonrpc": "2.0", "id": request.ID, "result": result})
	}))
	defer server.Close()
	for _, tc := range []struct {
		name, tx, status string
		want             int
	}{
		{"pending", "", "", models.StatusCommitted},
		{"missing status", hash, "", models.StatusCommitted},
		{"unknown status", hash, "0x2", models.StatusCommitted},
		{"wrong transaction", common.HexToHash("0x2").Hex(), "0x1", models.StatusCommitted},
		{"reverted", hash, "0x0", models.StatusFailed},
		{"succeeded", hash, "0x1", models.StatusConfirmed},
	} {
		t.Run(tc.name, func(t *testing.T) {
			if tc.tx != "" {
				receipt := map[string]string{"transactionHash": tc.tx, "blockHash": hash, "blockNumber": "0x1"}
				if tc.status != "" {
					receipt["status"] = tc.status
				}
				result = receipt
			}
			if got := receiptStatus(context.Background(), server.URL, hash); got != tc.want {
				t.Fatalf("got %d", got)
			}
		})
	}
	for _, url := range []string{"", "://invalid"} {
		if receiptStatus(context.Background(), url, hash) != models.StatusCommitted {
			t.Fatal("missing RPC is not evidence of failure")
		}
	}
}
