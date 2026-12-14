# N42 native names

This registry is independent of Ethereum ENS and public DNS. The payment recipient is always the current active owner. No administrator can reassign names. There is no upgrade, lost-key recovery or name reservation. The treasury and its pricing authority cannot be replaced. Back up the dedicated encrypted keystore and retain independent access to its password.

## Mainnet deployment

- N42 chain 94, block 14716141, transaction `0x6c4eeccf97be12750a7fb01debdeaf3332794382c3affb0cc1ebcc26cfaef215`
- Contract `0x54aFbbb54af01d7F3BbFB8Ed893B6cC651877d28`
- Treasury `0xb1b42D9F420B19f853ff5020C19bFe5f43826920`
- Runtime Keccak-256 `0x35ce32fbff5e77572794f76ce7b6300bea43fb5918fd5f82ba4b1c9f3f520e85`
- Source commit `a3a957b92`, constructor arguments (treasury, 4000000000000000000). No third-party audit.
- Run `web/build.sh` to build the static dApp in web/dist. Publish just these files at https://n42.world/names/ and preserve this directory during site updates. Validate the public ABI, runtime hash and live quotes after publication. The dApp never needs a server key.

## Pricing and registration

Initial annual fees in native N are 4 for 5–32 characters, 128 for 4, and 512 for 3. Gas is additional. The initial reference of 1 N per USD is a project pricing decision. The contract does not read an exchange rate. Only the treasury can schedule a new base fee with seven days' notice. Replacing a pending change restarts the delay. The multipliers are fixed. Anyone can trigger withdraw, which pays only the fixed treasury.

Use a lowercase ASCII label without the suffix, 3–32 letters, digits or isolated internal hyphens. Check available(label), including the expiry grace period. Generate a fresh random 32-byte salt locally. Keep it until registration is confirmed. Compute keccak256(abi.encode(uint256(chainId), address(registry), string(label), address(sender), bytes32(salt))) offline. Send commit(digest) with zero value, then register(label, salt, term) from the same account starting 60 seconds after inclusion and before another 24 hours pass. A commitment does not reserve a name. Read quote(label,term) again before signing, send exactly the quoted amount in base units and confirm resolve(label) matches the signer. Each term is 1–10 years of 365 days. Anyone can renew(label,term) at the same price from the existing expiry. Resolution and transfers stop at expiry. Re-registration opens 90 days later without a premium. Only the owner can setPrimary(label) or transfer(label,to). An empty primary clears reverse lookup. Transfers and re-registration clear the previous primary.

## Verification

Run ./smoke.sh with Foundry, solc 0.8.30, Python 3 and the wallet Flutter SDK after dependency resolution. It deploys to an ephemeral loopback Anvil node on port 19842, registers alice.n42 and tests Flutter reads.

Build from this directory using foundry.toml. Compare the deployed runtime using `cast code "$REGISTRY" --rpc-url https://rpc.n42.world | cast keccak` against `forge inspect N42Registry deployedBytecode | cast keccak` and the wallet pin in lib/features/wallet/services/n42_registry.dart. Verify chain 94, receipt, treasury and all three quotes before changing the wallet default or using `--dart-define=N42_NS_REGISTRY=<verified address>`. The wallet reads records directly from RPC. Its .n42 action opens the registration dApp. Transfer, ExpiryChanged and PrimaryChanged events support indexing. Do not send .n42 registrations to the .eth manager.
