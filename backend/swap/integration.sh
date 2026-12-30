#!/usr/bin/env bash
# Read mainnet state only. All signatures, balances and writes stay on chain 31337.
set -euo pipefail
cd "$(dirname "$0")"
umask 077
tmp=$(mktemp -d)
cleanup() {
  if [[ -n ${pid:-} ]]; then kill "$pid" 2>/dev/null || true; fi
  if [[ -n ${pg:-} ]]; then docker rm -fv "$pg" >/dev/null; fi
  rm -rf "$tmp"
}
trap cleanup EXIT
port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1])')
export TEST_RPC="http://127.0.0.1:$port"
anvil --host 127.0.0.1 --port "$port" --chain-id 31337 --mnemonic-random --silent \
  --fork-url https://ethereum-rpc.publicnode.com >"$tmp/node.log" 2>&1 &
pid=$!
password=$(openssl rand -hex 24)
pg=$(docker run -d --rm -p 127.0.0.1::5432 -e POSTGRES_PASSWORD="$password" postgres:16-alpine)
for i in {1..60}; do
  kill -0 "$pid"
  if docker exec "$pg" pg_isready -h 127.0.0.1 -U postgres >/dev/null && [[ $(cast chain-id --rpc-url "$TEST_RPC" 2>/dev/null) == 31337 ]]; then break; fi
  sleep 1
done
kill -0 "$pid"
[[ $(cast chain-id --rpc-url "$TEST_RPC") == 31337 ]]
export SWAP_TEST_DSN="postgres://postgres:$password@$(docker port "$pg" 5432/tcp)/postgres?sslmode=disable"
GIN_MODE=release go test -v -tags integration -run '^TestForkSwap$' -count=1 -timeout 240s .
