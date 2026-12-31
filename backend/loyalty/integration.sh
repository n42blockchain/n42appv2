#!/usr/bin/env bash
# Local services only. Do not reuse any release configuration.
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
(cd ../../contracts/loyalty && forge build --offline --quiet)
port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1])')
export TEST_RPC="http://127.0.0.1:$port"
anvil --host 127.0.0.1 --port "$port" --chain-id 31337 --mnemonic-random --config-out "$tmp/anvil.json" >"$tmp/node.log" 2>&1 &
pid=$!
password=$(openssl rand -hex 24)
pg=$(docker run -d --rm -p 127.0.0.1::5432 -e POSTGRES_PASSWORD="$password" postgres:16-alpine)
for i in {1..60}; do
  kill -0 "$pid"
  if [[ -s "$tmp/anvil.json" ]] && docker exec "$pg" pg_isready -h 127.0.0.1 -U postgres >/dev/null; then break; fi
  sleep 0.5
done
kill -0 "$pid"
docker exec "$pg" pg_isready -h 127.0.0.1 -U postgres >/dev/null
export TEST_DSN="postgres://postgres:$password@$(docker port "$pg" 5432/tcp)/postgres?sslmode=disable"
read -r owner operator TEST_OPERATOR < <(python3 -c 'import json,sys; d=json.load(open(sys.argv[1]));print(*d["available_accounts"][:2],d["private_keys"][1])' "$tmp/anvil.json")
export TEST_OPERATOR
bytecode=$(python3 -c 'import json; print(json.load(open("../../contracts/loyalty/out/N42LoyaltyPoints.sol/N42LoyaltyPoints.json"))["bytecode"]["object"])')
args=$(cast abi-encode 'constructor(address)' "$operator")
TEST_CONTRACT=$(cast send --rpc-url "$TEST_RPC" --unlocked --from "$owner" --json --create "$bytecode${args#0x}" | python3 -c 'import json,sys;print(json.load(sys.stdin)["contractAddress"])')
export TEST_CONTRACT
N42_RPC_URL="$TEST_RPC" LOYALTY_CONTRACT_ADDRESS="$TEST_CONTRACT" LOYALTY_OPERATOR="$operator" \
  LOYALTY_OWNER="$owner" ../../contracts/loyalty/verify_deployment.sh 31337
docker exec "$pg" createdb -U postgres n42_loyalty_offchain
export TEST_OFFCHAIN_DSN="${TEST_DSN%/postgres*}/n42_loyalty_offchain?sslmode=disable"
GIN_MODE=release go test -tags integration -run '^TestLocal(CheckIn|Offchain)$' -count=1 -timeout 90s .
