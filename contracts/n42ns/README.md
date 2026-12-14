# N42 native names (local candidate)

Run `./smoke.sh` with Foundry, solc 0.8.30, Python 3 and the wallet Flutter SDK after Flutter dependency resolution. It deploys to an ephemeral loopback Anvil node, registers alice.n42 and tests Flutter reads. Port 19842 must be free.

This namespace is independent of Ethereum ENS and public DNS. No mainnet address is assigned here. Review the policy before signing. This candidate has no administrator, recovery, renewal, fee, reserved names or upgrade mechanism. Permanent free names can be bulk claimed. A transfer changes the recipient and clears the old primary. A lost key cannot be replaced by an operator.

## Registration

Use a lowercase ASCII label without the suffix, 3–32 letters, digits or isolated internal hyphens. Check resolve(label) for the zero address. Generate a fresh random 32-byte salt locally. Keep it until registration is confirmed. Compute keccak256(abi.encode(uint256(chainId), address(registry), string(label), address(sender), bytes32(salt))) offline. Send commit(digest), then register(label, salt) from the same account starting 60 seconds after inclusion and before another 24 hours pass. A commitment does not reserve a name. Confirm resolve(label) matches the signer before offering setPrimary(label). Empty primary clears reverse lookup. All calls carry zero value.

## Release checks

Build from this directory using foundry.toml. Compare the deployed runtime using `cast code "$REGISTRY" --rpc-url https://rpc.n42.world | cast keccak` against `forge inspect N42Registry deployedBytecode | cast keccak` and the wallet pin in lib/features/wallet/services/n42_registry.dart. Verify chain 94, deployment receipt and ownership behavior before building with `--dart-define=N42_NS_REGISTRY=<verified address>`. The wallet reads records directly from RPC. It does not expose a native registration screen. Transfer and PrimaryChanged events support future indexing. Do not send .n42 registrations to the .eth manager.
