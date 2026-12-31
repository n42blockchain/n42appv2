#!/usr/bin/env bash
# Read-only preflight. No signing credentials are required.
set -euo pipefail
cd "$(dirname "$0")"
: "${N42_RPC_URL:?set N42_RPC_URL}"
: "${LOYALTY_CONTRACT_ADDRESS:?set LOYALTY_CONTRACT_ADDRESS}"
: "${LOYALTY_OPERATOR:?set the public operator address}"
: "${LOYALTY_OWNER:?set the expected owner address}"
fail() { echo "$1" >&2; exit 1; }
for address in "$LOYALTY_CONTRACT_ADDRESS" "$LOYALTY_OPERATOR" "$LOYALTY_OWNER"; do
  [[ "$address" =~ ^0x[0-9a-fA-F]{40}$ && "$address" != 0x0000000000000000000000000000000000000000 ]] || fail 'Invalid address'
done
export ETH_RPC_URL="$N42_RPC_URL"
expected=${1:-1142}
case "$expected" in
  1142|94) ;;
  31337) [[ "$N42_RPC_URL" == http://127.0.0.1:* ]] || fail 'Use a loopback RPC for Anvil' ;;
  *) fail 'Unexpected chain' ;;
esac
[[ "$(cast chain-id)" == "$expected" ]] || fail 'Chain ID mismatch'
forge build --offline --quiet
runtime=$(python3 -c 'import json; print(json.load(open("out/N42LoyaltyPoints.sol/N42LoyaltyPoints.json"))["deployedBytecode"]["object"])')
[[ "$runtime" == 0x?* && "$(cast code "$LOYALTY_CONTRACT_ADDRESS")" == "$runtime" ]] || fail 'Runtime bytecode mismatch'
owner=$(cast call "$LOYALTY_CONTRACT_ADDRESS" 'owner()(address)')
[[ "$owner" == "$(cast to-check-sum-address "$LOYALTY_OWNER")" ]] || fail 'Owner mismatch'
[[ "$owner" != "$(cast to-check-sum-address "$LOYALTY_OPERATOR")" ]] || fail 'Owner and operator must differ'
[[ "$(cast call "$LOYALTY_CONTRACT_ADDRESS" 'operators(address)(bool)' "$LOYALTY_OPERATOR")" == true ]] || fail 'Inactive operator'
[[ "$(cast call "$LOYALTY_CONTRACT_ADDRESS" 'paused()(bool)')" == false ]] || fail 'Contract paused'
[[ "$(cast balance "$LOYALTY_OPERATOR")" =~ ^[1-9][0-9]*$ ]] || fail 'Operator needs gas funds'
echo "Chain $expected: runtime, owner, operator, pause state and nonzero gas balance verified"
