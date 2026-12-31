//go:build integration

package main

import (
	"bytes"
	"context"
	"crypto/ecdsa"
	"encoding/json"
	"math/big"
	"net/http"
	"net/http/httptest"
	"os"
	"strings"
	"testing"
	"time"

	"github.com/ethereum/go-ethereum"
	"github.com/ethereum/go-ethereum/accounts"
	"github.com/ethereum/go-ethereum/common"
	"github.com/ethereum/go-ethereum/common/hexutil"
	"github.com/ethereum/go-ethereum/core/types"
	"github.com/ethereum/go-ethereum/crypto"
	"github.com/ethereum/go-ethereum/ethclient"
	"github.com/n42/n42appv2/backend/swap/db"
	"github.com/n42/n42appv2/backend/swap/monitor"
	"github.com/n42/n42appv2/backend/swap/services"
)

type body = map[string]any

func request(t *testing.T, base, token, path string, data body, status int) body {
	t.Helper()
	method := "GET"
	if data != nil {
		method = "POST"
	}
	raw, _ := json.Marshal(data)
	req, _ := http.NewRequest(method, base+"/v2/dex/"+path, bytes.NewReader(raw))
	req.Header.Set("Content-Type", "application/json")
	if token != "" {
		req.Header.Set("Authorization", "Bearer "+token)
	}
	client := http.Client{Timeout: 25 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}
	res, err := client.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	defer res.Body.Close()
	var v body
	if json.NewDecoder(res.Body).Decode(&v) != nil || res.StatusCode != status {
		t.Fatalf("%s: %d want %d", path, res.StatusCode, status)
	}
	out, _ := v["data"].(map[string]any)
	return out
}
func loginWallet(t *testing.T, base string, key *ecdsa.PrivateKey) string {
	wallet := crypto.PubkeyToAddress(key.PublicKey).Hex()
	nonce := request(t, base, "", "auth/challenge", body{"wallet": wallet}, 200)["nonce"].(string)
	sig, err := crypto.Sign(accounts.TextHash([]byte(swapMessage(wallet, nonce))), key)
	if err != nil {
		t.Fatal(err)
	}
	return request(t, base, "", "auth/verify", body{"wallet": wallet, "nonce": nonce, "signature": hexutil.Encode(sig)}, 200)["token"].(string)
}
func quoteETH(t *testing.T, base, token, wallet string) body {
	return request(t, base, token, "quote", body{"chain": "ETH", "user_addr": wallet, "token_in": weth, "token_out": usdc, "amount_in": "10000000000000000", "slippage_bps": 50}, 200)
}
func TestPublicSwapLogin(t *testing.T) {
	if os.Getenv("SWAP_PUBLIC_CHECK") != "1" {
		t.Skip()
	}
	const base = "https://api.n42.world/swap"
	key, _ := crypto.GenerateKey()
	token := loginWallet(t, base, key)
	request(t, base, token, "history", nil, 200)
	if os.Getenv("SWAP_PUBLIC_QUOTE") == "1" {
		q := quoteETH(t, base, token, crypto.PubkeyToAddress(key.PublicKey).Hex())
		id := q["order_id"].(string)
		request(t, base, token, "preflight?order_id="+id, nil, 200)
		t.Logf("mainnet read-only RPC quote for 0.01 WETH: %s USDC base units", q["amount_out_raw"])
		time.Sleep(31 * time.Second)
		request(t, base, token, "preflight?order_id="+id, nil, 409)
	}
	request(t, base, token, "auth/logout", body{}, 200)
	request(t, base, token, "history", nil, 401)
}
func TestForkSwap(t *testing.T) {
	url := os.Getenv("TEST_RPC")
	if !strings.HasPrefix(url, "http://127.0.0.1:") {
		t.Skip()
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	rpc, err := ethclient.Dial(url)
	if err != nil {
		t.Fatal(err)
	}
	defer rpc.Close()
	chain, err := rpc.ChainID(ctx)
	if err != nil || chain.Cmp(big.NewInt(31337)) != 0 {
		t.Fatal("local fork required")
	}
	store, err := db.New(os.Getenv("SWAP_TEST_DSN"))
	if err != nil {
		t.Fatal(err)
	}
	urls := map[string]string{"ETH": url}
	r := ethRouter(store, &ethBackend{rpc, services.NewUniswapAdapter(urls)}, 31337)
	srv := httptest.NewServer(r)
	defer srv.Close()
	key, _ := crypto.GenerateKey()
	other, _ := crypto.GenerateKey()
	wallet := crypto.PubkeyToAddress(key.PublicKey)
	token := loginWallet(t, srv.URL, key)
	token2 := loginWallet(t, srv.URL, other)
	if err = rpc.Client().CallContext(ctx, nil, "anvil_setBalance", wallet, "0xde0b6b3a7640000"); err != nil {
		t.Fatal(err)
	}
	send := func(to common.Address, data []byte, value *big.Int) string {
		nonce, e := rpc.PendingNonceAt(ctx, wallet)
		if e != nil {
			t.Fatal(e)
		}
		price, e := rpc.SuggestGasPrice(ctx)
		if e != nil {
			t.Fatal(e)
		}
		gas, e := rpc.EstimateGas(ctx, ethereum.CallMsg{From: wallet, To: &to, Value: value, Data: data, GasPrice: price})
		if e != nil {
			t.Fatal(e)
		}
		tx, e := types.SignNewTx(key, types.LatestSignerForChainID(chain), &types.LegacyTx{Nonce: nonce, GasPrice: price, Gas: (gas*102 + 99) / 100, To: &to, Value: value, Data: data})
		if e != nil {
			t.Fatal(e)
		}
		if e = rpc.SendTransaction(ctx, tx); e != nil {
			t.Fatal(e)
		}
		receipt, e := rpc.TransactionReceipt(ctx, tx.Hash())
		for i := 0; e == ethereum.NotFound && i < 150; i++ {
			time.Sleep(200 * time.Millisecond)
			receipt, e = rpc.TransactionReceipt(ctx, tx.Hash())
		}
		if e != nil || receipt.Status != 1 {
			t.Fatalf("fork transaction failed: %v", e)
		}
		return tx.Hash().Hex()
	}
	amount := big.NewInt(10000000000000000)
	send(common.HexToAddress(weth), common.FromHex("0xd0e30db0"), amount)
	router := common.HexToAddress("0x68b3465833fb72A70ecDF485E0e4C7bD8665Fc45")
	approval := send(common.HexToAddress(weth), bytes.Join([][]byte{common.FromHex("0x095ea7b3"), common.LeftPadBytes(router.Bytes(), 32), common.LeftPadBytes(amount.Bytes(), 32)}, nil), big.NewInt(0))
	q := quoteETH(t, srv.URL, token, wallet.Hex())
	id := q["order_id"].(string)
	if common.HexToAddress(q["router_addr"].(string)) != router {
		t.Fatal("wrong router")
	}
	request(t, srv.URL, token2, "preflight?order_id="+id, nil, 404)
	request(t, srv.URL, token, "commit", body{"order_id": id, "tx_hash": approval}, 409)
	request(t, srv.URL, token, "preflight?order_id="+id, nil, 200)
	hash := send(router, common.FromHex(q["calldata"].(string)), big.NewInt(0))
	commit := body{"order_id": id, "tx_hash": hash}
	request(t, srv.URL, token2, "commit", commit, 404)
	request(t, srv.URL, token, "commit", commit, 200)
	request(t, srv.URL, token, "commit", commit, 200)
	request(t, srv.URL, token, "preflight?order_id="+id, nil, 409)
	go monitor.Run(ctx, store, urls)
	balanceOf := append(common.FromHex("0x70a08231"), common.LeftPadBytes(wallet.Bytes(), 32)...)
	out := common.HexToAddress(usdc)
	balance, e := rpc.CallContract(ctx, ethereum.CallMsg{To: &out, Data: balanceOf}, nil)
	got := new(big.Int).SetBytes(balance)
	if e != nil || got.Sign() <= 0 || got.String() != q["amount_out_raw"] {
		t.Fatalf("output %s vs quote %v: %v", got, q["amount_out_raw"], e)
	}
	if len(request(t, srv.URL, token2, "history?user="+wallet.Hex(), nil, 200)["list"].([]any)) != 0 {
		t.Fatal("cross wallet history")
	}
	for range 60 {
		rows := request(t, srv.URL, token, "history", nil, 200)["list"].([]any)
		if len(rows) == 1 && rows[0].(map[string]any)["status"] == float64(2) {
			t.Logf("fork 31337, 0.01 WETH -> %s USDC base units, tx %s", got, hash)
			return
		}
		time.Sleep(100 * time.Millisecond)
	}
	t.Fatal("not confirmed")
}
