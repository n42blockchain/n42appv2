package db

import (
	"os"
	"testing"
	"time"

	"github.com/google/uuid"
)

func TestNewOrdersAndCommitRetry(t *testing.T) {
	dsn := os.Getenv("SWAP_TEST_DSN")
	if dsn == "" {
		t.Skip("requires disposable PostgreSQL SWAP_TEST_DSN")
	}
	d, err := New(dsn)
	if err != nil {
		t.Fatal(err)
	}
	defer d.db.Close()
	id := uuid.NewString()
	if err = d.InsertOrder(id, id, "ETH", "in", "out", "A", "B", "1", "2", "test"); err != nil {
		t.Fatal(err)
	}
	if err = d.InsertLimitOrder(id, id, "ETH", "in", "out", "A", "B", "1", "2", time.Now().Unix()+3600); err != nil {
		t.Fatal(err)
	}
	if o, e := d.GetOrder(id); e != nil || o.TxHash != "" {
		t.Errorf("get pending: %v", e)
	}
	if rows, e := d.ListOrders(id, 1, 20); e != nil || len(rows) != 1 {
		t.Errorf("history: %v", e)
	}
	if rows, e := d.ListUserLimitOrders(id, 1, 20); e != nil || len(rows) != 1 {
		t.Errorf("limits: %v", e)
	}
	if rows, e := d.ListActiveLimitOrders(); e != nil || len(rows) == 0 {
		t.Errorf("active: %v", e)
	}
	if err = d.UpdateTxHash(id, "first"); err != nil {
		t.Fatal(err)
	}
	if rows, e := d.PendingAfter(0); e != nil || len(rows) != 1 || rows[0].OrderID != id || rows[0].TxHash != "first" {
		t.Fatalf("pending after restart: %v", e)
	} else if next, e := d.PendingAfter(rows[0].ID); e != nil || len(next) != 0 {
		t.Fatal("cursor repeated order")
	}
	if err = d.UpdateStatus(id, 2); err != nil {
		t.Fatal(err)
	}
	if err = d.UpdateTxHash(id, "first"); err != ErrAlreadyCommitted {
		t.Fatal(err)
	}
	if err = d.UpdateTxHash(id, "second"); err != ErrAlreadyCommitted {
		t.Error("replaced committed hash")
	}
	if rows, e := d.PendingAfter(0); e != nil || len(rows) != 0 {
		t.Fatal("terminal order queued again")
	}
	if o, e := d.GetOrder(id); e != nil || o.TxHash != "first" || o.Status != 2 {
		t.Errorf("terminal state changed: %v", e)
	}
}
