#!/usr/bin/env bash
# Execute a fresh public wallet fixture in an isolated N42 Go state database.
set -euo pipefail
cd "$(dirname "$0")/.."
client="${1:-../N42-gov5}"
revision=51ef1863c0ca87b0db02386dd041b5061e1be1b1
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
git -C "$client" archive "$revision" | tar -xf - -C "$work"
cp scripts/falcon_interop/wallet_transfer_test.go "$work/internal/"
export N42_FALCON_PUBLIC_FIXTURE="$work/common/transaction/testdata/falcon512_wallet_v1.json"
rm "$N42_FALCON_PUBLIC_FIXTURE"
bash scripts/test_falcon_native.sh
test -s "$N42_FALCON_PUBLIC_FIXTURE"
cd "$work"
go test -count=1 -v ./common/transaction ./internal/txspool ./internal \
  -run '^Test(PQWireWalletVector|FalconAdmissionRequiresActivationAndVerifiedSender|WalletFalconExecution)$'
