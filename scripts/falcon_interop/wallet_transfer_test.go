// Run inside the pinned N42 Go client via scripts/test_falcon_interop.sh.
package internal

import (
	"encoding/json"
	"math/big"
	"os"
	"testing"

	"github.com/holiman/uint256"
	"github.com/n42blockchain/N42/common"
	"github.com/n42blockchain/N42/common/block"
	"github.com/n42blockchain/N42/common/hexutil"
	"github.com/n42blockchain/N42/common/transaction"
	"github.com/n42blockchain/N42/common/types"
	"github.com/n42blockchain/N42/crypto"
	"github.com/n42blockchain/N42/crypto/falcon"
	"github.com/n42blockchain/N42/internal/vm"
	"github.com/n42blockchain/N42/lib/kv/memdb"
	"github.com/n42blockchain/N42/modules/state"
)

func TestWalletFalconExecution(t *testing.T) {
	var input struct{ Sender, RawTransaction string }
	blob, err := os.ReadFile("../common/transaction/testdata/falcon512_wallet_v1.json")
	if err != nil {
		t.Fatal(err)
	}
	if err = json.Unmarshal(blob, &input); err != nil {
		t.Fatal(err)
	}
	raw := hexutil.MustDecode(input.RawTransaction)
	tx, err := transaction.DecodeEthereumTransaction(raw)
	if err != nil {
		t.Fatal(err)
	}
	config := nativeShapeTestConfig()
	config.ChainID = big.NewInt(94)
	config.PQTxBlock = big.NewInt(0)
	sender, err := transaction.Sender(transaction.NewFalconTransactionSigner(config.ChainID), tx)
	if err != nil || sender != types.HexToAddress(input.Sender) {
		t.Fatalf("sender: %v", err)
	}
	var evidence struct {
		Challenge string
		Proof     struct{ Format, PublicKey, Signature string }
	}
	proof, err := os.ReadFile("../common/transaction/testdata/falcon512_wallet_v1.json.proof")
	if err != nil {
		t.Fatal(err)
	}
	if err = json.Unmarshal(proof, &evidence); err != nil {
		t.Fatal(err)
	}
	rawKey := hexutil.MustDecode(evidence.Proof.PublicKey)
	pk, err := falcon.PublicKeyFromBytes(rawKey)
	if err != nil || evidence.Proof.Format != "n42-falcon-address-proof-v1" ||
		types.BytesToAddress(crypto.Keccak256(rawKey)[12:]) != sender {
		t.Fatal("wrong proof signer")
	}
	digest := crypto.Keccak256([]byte("N42/Falcon-512/address-proof/v1\n94\n" + input.Sender + "\n" + evidence.Challenge))
	if !falcon.Verify(pk, digest, hexutil.MustDecode(evidence.Proof.Signature)) {
		t.Fatal("invalid ownership proof")
	}
	t.Log("address proof verified")
	recipient := types.HexToAddress("0x2222222222222222222222222222222222222222")
	coinbase := types.HexToAddress("0x1111111111111111111111111111111111111111")
	db := memdb.NewTestDB(t)
	ibs := state.New(state.NewPlainState(memdb.BeginRw(t, db), 1))
	ibs.CreateAccount(sender, false)
	ibs.AddBalance(sender, uint256.NewInt(1000000000))
	excess := uint64(0)
	header := &block.Header{Number: uint256.NewInt(1), GasLimit: 30000000, Time: 1, BaseFee: uint256.NewInt(7), Difficulty: uint256.NewInt(0), ExcessBlobGas: &excess}
	gp := new(common.GasPool).AddGas(header.GasLimit)
	var used uint64
	apply := func() (*block.Receipt, error) {
		r, _, err := ApplyTransaction(config, func(uint64) types.Hash { return types.Hash{} }, nil, &coinbase, gp, ibs, state.NewNoopWriter(), header, tx, &used, vm.Config{})
		return r, err
	}
	receipt, err := apply()
	if err != nil {
		t.Fatal(err)
	}
	if receipt == nil || receipt.Type != 5 || receipt.GasUsed != 21000 ||
		receipt.Status != block.ReceiptStatusSuccessful || receipt.TxHash != crypto.Keccak256Hash(raw) ||
		ibs.GetNonce(sender) != 1 || !ibs.GetBalance(recipient).Eq(uint256.NewInt(123456789)) {
		t.Fatal("receipt, nonce or value mismatch")
	}
	if _, err = apply(); err == nil || !ibs.GetBalance(recipient).Eq(uint256.NewInt(123456789)) || ibs.GetNonce(sender) != 1 {
		t.Fatal("duplicate settlement")
	}
	t.Logf("hash=%s gas=%d credited=123456789 nonce=1 duplicate rejected", receipt.TxHash.Hex(), used)
}
