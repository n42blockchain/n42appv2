package monitor

import (
	"context"
	"log"
	"sync"
	"time"

	"github.com/ethereum/go-ethereum/common"
	"github.com/ethereum/go-ethereum/common/hexutil"
	"github.com/ethereum/go-ethereum/rpc"
	"github.com/n42/n42appv2/backend/swap/db"
	"github.com/n42/n42appv2/backend/swap/models"
)

// Run polls the persistent queue, including submissions made before a restart.
// A moving cursor prevents slow or unsupported chains from blocking later orders.
func Run(ctx context.Context, store *db.DB, urls map[string]string) {
	var cursor int64
	ticker := time.NewTicker(5 * time.Second)
	defer ticker.Stop()
	for ctx.Err() == nil {
		rows, err := store.PendingAfter(cursor)
		if err != nil {
			log.Print("[monitor] pending query failed")
		} else {
			var workers sync.WaitGroup
			for _, order := range rows {
				cursor = order.ID
				workers.Go(func() {
					status := receiptStatus(ctx, urls[order.Chain], order.TxHash)
					if status != models.StatusCommitted && store.UpdateStatus(order.OrderID, status) != nil {
						log.Print("[monitor] receipt update failed")
					}
				})
			}
			workers.Wait()
			if len(rows) < db.ReceiptBatchSize {
				cursor = 0
			}
		}
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
		}
	}
}

// Only a matching mined receipt can resolve a pending EVM transaction.
func receiptStatus(parent context.Context, url, hash string) int {
	var tx common.Hash
	if url == "" || tx.UnmarshalText([]byte(hash)) != nil || tx == (common.Hash{}) {
		return models.StatusCommitted
	}
	ctx, cancel := context.WithTimeout(parent, 5*time.Second)
	defer cancel()
	client, err := rpc.DialContext(ctx, url)
	if err != nil {
		return models.StatusCommitted
	}
	defer client.Close()
	var receipt *struct {
		Tx     common.Hash     `json:"transactionHash"`
		Block  common.Hash     `json:"blockHash"`
		Height *hexutil.Uint64 `json:"blockNumber"`
		Status *hexutil.Uint64 `json:"status"`
	}
	err = client.CallContext(ctx, &receipt, "eth_getTransactionReceipt", tx)
	if err != nil || receipt == nil || receipt.Tx != tx || receipt.Block == (common.Hash{}) || receipt.Height == nil || receipt.Status == nil {
		return models.StatusCommitted
	}
	switch *receipt.Status {
	case 0:
		return models.StatusFailed
	case 1:
		return models.StatusConfirmed
	default:
		return models.StatusCommitted
	}
}
