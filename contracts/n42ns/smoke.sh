#!/usr/bin/env bash
# Ephemeral local chain only. No project key or external RPC.
set -euo pipefail
cd "$(dirname "$0")"
forge test --offline
export ETH_RPC_URL=http://127.0.0.1:19842
anvil --host 127.0.0.1 --port 19842 --chain-id 94 --silent >/dev/null &
pid=$!
trap 'kill "$pid" 2>/dev/null || true' EXIT
for i in {1..50}; do
  cast chain-id >/dev/null 2>&1 && break
  sleep .1
done
kill -0 "$pid"
[[ $(cast chain-id) == 94 ]]
owner=$(cast rpc eth_accounts | python3 -c 'import json,sys; print(json.load(sys.stdin)[0].lower())')
address=$(forge create src/N42Registry.sol:N42Registry --broadcast --unlocked --from "$owner" --json --constructor-args "$owner" 4000000000000000000 | python3 -c 'import json,sys; print(json.load(sys.stdin)["deployedTo"])')
salt=$(openssl rand -hex 32)
digest=$(cast keccak "$(cast abi-encode 'f(uint256,address,string,address,bytes32)' 94 "$address" alice "$owner" "0x$salt")")
send() {
  cast send --unlocked --from "$owner" "$address" "$@" >/dev/null
}
send 'commit(bytes32)' "$digest"
cast rpc evm_increaseTime 61 >/dev/null
cast rpc evm_mine >/dev/null
send --value 4ether 'register(string,bytes32,uint256)' alice "0x$salt" 1
send 'setPrimary(string)' alice
echo "Runtime $(cast code "$address" | cast keccak)"
cd ../..
flutter test --no-pub --dart-define=N42_LOCAL_TEST_RPC="$ETH_RPC_URL" \
  --dart-define=N42_NS_REGISTRY="$address" --dart-define=N42_TEST_OWNER="$owner" \
  test/features/ens/n42_registry_test.dart
