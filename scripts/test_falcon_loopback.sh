#!/usr/bin/env bash
# Local, ephemeral N42-rs dev chain only. No external RPC or funding.
set -euo pipefail
umask 077
cd "$(dirname "$0")/.."
root=$PWD
rev=2d7e88b63f9c13fe886bbd22090ed414bc606732
work=$(mktemp -d)
export N42_TEST_DIR="$work"
trap 'rm -rf "$work"' EXIT
git -C "${1:-../N42-rs}" archive "$rev" | tar -xf - -C "$work"
git -C "$work" apply --unidiff-zero "$root/scripts/falcon_interop/loopback.patch"
host=$(rustc -vV | awk '/^host:/{print $2}')
case "$(uname -s)" in
  Darwin) ext=dylib ;;
  Linux) ext=so ;;
  *) echo "Use macOS or Linux" >&2; exit 2 ;;
esac
export N42_PQ_LIBRARY="$root/rust/n42_pq/target/host-tests/$host/release/libn42_pq.$ext"
cargo build --release --locked --target "$host" --manifest-path rust/n42_pq/Cargo.toml \
  --target-dir rust/n42_pq/target/host-tests
(
  cd "$work"
  dart --packages="$root/.dart_tool/package_config.json" "$root/scripts/falcon_interop/create_fixture.dart"
  export VERGEN_GIT_SHA="$rev" VERGEN_GIT_DIRTY=true VERGEN_GIT_DESCRIBE=wallet-local-e2e
  export CARGO_PROFILE_TEST_DEBUG=0
  cargo test --locked -p n42-testing test_falcon_transfer__is_mined_and_typed_0x05
) &
node=$!
until [[ -s "$work/endpoint" ]]; do
  if ! kill -0 "$node" 2>/dev/null; then wait "$node"; exit 1; fi
  sleep 1
done
result=0
flutter test --no-pub --reporter expanded test/helpers/falcon_loopback.dart || result=$?
wait "$node"
test -s "$work/confirmed" && test "$result" = 0
