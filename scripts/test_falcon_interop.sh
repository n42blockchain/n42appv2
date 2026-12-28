#!/usr/bin/env bash
# Execute a fresh public wallet fixture in an isolated N42 Go state database.
set -euo pipefail
cd "$(dirname "$0")/.."
client="${1:-../N42-gov5}"
revision=1a3837b5f3558ef7b748743ecb8b67908f3cf05b
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
git -C "$client" archive "$revision" | tar -xf - -C "$work"
cp scripts/falcon_interop/wallet_transfer_test.go "$work/internal/"
export N42_FALCON_PUBLIC_FIXTURE="$work/common/transaction/testdata/falcon512_wallet_v1.json"
rm "$N42_FALCON_PUBLIC_FIXTURE"
bash scripts/test_falcon_native.sh
test -s "$N42_FALCON_PUBLIC_FIXTURE"
if [[ -n "${2:-}" ]]; then
  mkdir "$work/rs"
  git -C "$2" archive b039d7414dee6505f81e18bee123b2eb1cd688f9 | tar -xf - -C "$work/rs"
  cp "$N42_FALCON_PUBLIC_FIXTURE" "$work/rs/crates/n42/tx-types/tests/testdata/"
  (cd "$work/rs" && cargo test --locked -p n42-tx-types --test falcon)
fi
cd "$work"
go test -count=1 -v ./common/transaction ./internal/txspool ./internal \
  -run '^Test(PQWireWalletVector|FalconAdmissionRequiresActivationAndVerifiedSender|WalletFalconExecution)$'
