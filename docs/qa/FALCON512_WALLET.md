# Falcon-512 wallet integration

The Wallet Management screen opens an independent Falcon-512 account for an
eligible local wallet. Existing EVM recovery phrases do not restore this account.
Watch-only wallets cannot create or sign with it.

The implementation uses PQClean padded Falcon-512: 897-byte public keys,
1281-byte secret keys and 666-byte signatures. Native libraries are included for
iOS device/simulator and four Android ABIs. Build them from the locked source:

```sh
bash scripts/build_falcon_native.sh all
# Host-only verification; does not rebuild or replace the mobile packages.
bash scripts/test_falcon_native.sh
```

The host runner requires Rust/C build tools and the project's Flutter SDK on
PATH. Set `FLUTTER_BIN` to an explicit Flutter executable
when the default SDK differs. Run `flutter pub get` before it. The runner builds
for the Rust host target into `rust/n42_pq/target/host-tests`, runs the Rust test
and the Falcon Dart suites, and sets `N42_PQ_LIBRARY` for later GitHub Actions
steps. A missing toolchain, failed build or failed test fails the command.

Each sensitive operation requires OS device authentication. Secret keys live in
FlutterSecureStorage. Backups use PBKDF2-HMAC-SHA256 (310,000 iterations), a random
salt and AES-256-GCM. The wallet verifies a saved backup before allowing sends.
An account is never overwritten by creation or restore. The UI supports native
value transfers, exact integer wei and an explicit transaction/RPC preview.

Sending requires an exact `n42_getPQCapabilities` handshake, chain ID, pending
nonce and sufficient balance. The wallet checks its owner after asynchronous
steps, verifies the native signature locally, and persists an account-level
pending record with raw bytes before broadcast. Timeouts, RPC errors and
mismatched hashes retain this record. Use Query previous submission. The wallet
offers the identical bytes for explicit replay only if both receipt and transaction
are absent and the latest nonce is unchanged. Check balance, network and fees
if rejection persists. Legacy hash-only records cannot reconstruct the original
signature. Never create a second payment to resolve an unknown outcome.

If the nonce advanced, enter a second trusted RPC on a different host when
prompted. Query again. Both must see the spent nonce at a matching block at
least 12 deep and neither may see the original transfer. Clearing this record
does not prove payment. Verify with the recipient before another transfer.
Use independently operated endpoints. Hostnames alone cannot prove independence.

Canonical receipts need 12 confirmations before the pending
record is cleared. A failed receipt is reported as failed.

Offline exports include the signed raw transaction and its reviewed fields.
They contain public signatures, not secret keys. Backup exports contain the
password-encrypted secret and must be kept separate from their password.

The N42-rs and N42-gov5 feature branches provide matching 0x05 codecs and actual
signature verification. Existing endpoints remain disabled until an operator
activates compatible chain configuration. See each client's
`docs/spec/N42_TX_0x05.md` for activation and seven-node acceptance steps.

## Using the wallet

1. Open Wallet Management → Falcon-512. Create the independent account, save
   its encrypted backup separately and verify the saved copy. Use test funds.
2. For an offline ownership check, the verifier opens Address proof, enters
   the expected Falcon address from an independent source in From, and creates
   a new challenge. Keep this screen open. Share the random challenge only.
   The owner selects the same chain ID, pastes the challenge, checks the
   request, authenticates and signs. Copy the resulting signature JSON back to
   the verifier. Paste it into the signature field and verify within five
   minutes. A successful check consumes the local challenge. Expiry is enforced
   by the verifier, not embedded in the signature. This proves possession of a
   key. It grants no payment authority and does not establish a legal identity.
3. To send online, enter recipient and amount in wei. Leave nonce and both
   fee fields empty to fetch all three at review, or use the refresh button.
   Online sends estimate gas using the actual Falcon sender, recipient, value
   and empty data. Automatic gas limits add 2% rounded up to whole gas units
   to accommodate differing RPC estimates. A manual limit is preserved on
   send. The wallet rechecks the raw estimate before broadcasting,
   including imports and replays. Never assume 21000 for a new recipient.
   The proposed cap is twice the next base fee plus the suggested priority
   fee. Check the maximum fee in the review. To transfer offline, obtain
   the chain ID, pending nonce, gas estimate and fees from the intended network. Review the recipient, amount in wei and fee caps before
   signing. Share the exact exported JSON only with the intended broadcaster.
   Anyone with this signed transaction can submit it. Never share a backup.
4. On the connected device, select the same chain, enter the expected sender
   and paste the unmodified transfer JSON. Verify signed transfer, check the
   network and review all fields before confirming broadcast. Verification
   works offline. Network acceptance, inclusion and finality are separate.

The address proof signs Keccak-256 of the following ASCII text with LF
separators and no trailing LF. Hex fields are lowercase and include 0x.

```text
N42/Falcon-512/address-proof/v1
<decimal chain ID>
<20-byte sender>
<32-byte challenge>
```

## Client interoperability and operator request · 2026-12-28

Run from the wallet root after Flutter setup with Go, Cargo and both client
repositories available. The script extracts N42-gov5 `1a3837b5` and
N42-rs `b039d741` into a temporary directory. Omit the Rust path for
Go-only chain testing.

```sh
bash scripts/test_falcon_interop.sh ../N42-gov5 ../N42-rs
```

Go verifies a fresh address proof and executes the same signed transaction
checked by Rust. The isolated state must credit 123456789 wei, consume
21000 gas, advance the nonce to 1 and reject replay. The Go test is in-process.

### Single-node HTTP test

```sh
bash scripts/test_falcon_loopback.sh ../N42-rs
```

This optional test builds an isolated copy of N42-rs at `b039d741` using its
Cargo lockfile and the pinned node test patch. Set CARGO_TARGET_DIR to a
dedicated absolute cache directory to reuse dependencies. The patch registers
the same capability handler as the pinned node binary and funds a fresh
wallet address at genesis on the local test chain (1142). The wallet test
sets `config.pqTxBlock` to 0 and leaves the upstream height-2 test intact.
The Flutter test uses real HTTP on loopback, real native signing and
mocked device storage.
It requests nonce and fee suggestions, sends a pre-signed transfer with
fixed test fees, verifies the returned hash, waits for 12 canonical blocks,
then checks a type 0x5 success receipt, nonce, balance and pending cleanup.
The Rust test checks the pool, block, fees and invalid signature rejection.
It does not change either client checkout or any deployed chain.

The [wallet interface v1](../N42_PQ_WALLET_INTERFACE_V1.md) defines the wire
format. The app currently exposes native transfers only. Falcon cannot sign
personal_sign, EIP-712 or permit for ECDSA contracts. Funds sent to the
same address on unsupported chains may be unrecoverable.

### Operator handoff

The read-only probe of https://rpc.n42.world returned chain ID 0x5e and
JSON-RPC error -32601 for n42_getPQCapabilities. Keep public sending disabled
until a compatible endpoint is confirmed. Do not fall back to ECDSA.

**N42 chain team request**

- Supply an isolated test network, HTTPS RPC, genesis hash, unique chain ID,
  activation schedule, faucet and both client revisions. Align all validators.
  Set `config.pqTxBlock` to the same numeric activation height on both
  clients at or after London. Use 0 for a local genesis with London active.
  Do not change an existing genesis. Confirm fork rules and gas pricing.
- Return the following capability result with CHAIN_ID replaced by the
  actual hex quantity returned by eth_chainId.

```json
{"protocol":"n42-pq-v1","enabled":true,"transactionType":"0x05","algorithm":"Falcon-512","signatureEncoding":"padded-666","publicKeyMode":0,"chainId":"CHAIN_ID"}
```

- Relay eth_sendRawTransaction through both clients. Verify identical hashes,
  type 0x5 receipts, balances, nonce and 12 canonical confirmations across
  seven nodes. Reject premature, invalid and replayed transactions. Exercise
  restart, reorg and lost RPC responses. Record only public test evidence.
- Before public activation, verify restored signing on physical iOS and Android,
  review native implementations independently and approve consensus changes.

## Algorithm choice

This wallet follows the experimental N42 wire format. Algorithm changes need
a distinct consensus identifier and migration tests. [NIST FIPS 204](https://csrc.nist.gov/pubs/fips/204/final)
specifies ML-DSA. It cannot be substituted into the padded Falcon format.
The [Ethereum migration discussion](https://pq.ethereum.org/faq/) and
[X Layer address identification](https://web3.okx.com/help/okx-wallet-announcement-on-post-quantum-address-identification-in-x-layer-explorer)
inform the separate account design. Do not infer protection for an existing
EOA, recovery path or network from an address label or RPC capability.

## Acceptance boundaries

- Local automated tests and native builds do not prove production deployment.
- No real-device acceptance, mainnet send, App Store release or seven-node
  activation is included.
- New Falcon accounts need test funding after backup verification. The existing
  seven-node operator must confirm its endpoint and activation plan.
- This is Falcon-512 support, not a final FN-DSA/FIPS 206 certification or an
  independent cryptographic audit.

## Local evidence, 2026-10-30

- Falcon native/transaction/network suite: 15 passed with the real native library.
- Wallet management, signing policy, amount properties, serialization and EVM
  exact-amount regression suite: 46 passed (includes the earlier Falcon suite).
- Changed Dart source and tests: analyzer reported no issues.
- iOS x86_64 simulator Runner build: succeeded. All three `n42_pq_*` FFI entry
  points are present in the linked Runner.debug.dylib.
- iOS device/simulator native archives and all four Android native libraries
  rebuilt from the locked Rust crate. Full Android app/device QA is separate.
- Go client verifies the Dart public fixture. Rust verifies both independently
  generated wallet and Go fixtures, with storage/pool/JSON roundtrips.
- Wallet management route/owner/watch-only widget checks: 4 passed.
- Android `:app:mergeDebugNativeLibs` with JDK 21: succeeded. Packaged Falcon
  libraries match source SHA-256 hashes for arm64-v8a, armeabi-v7a, x86 and
  x86_64. This verifies packaging, not Android device runtime acceptance.

## Host verification refresh, 2026-11-06

- Rebuilt from Cargo.lock using rustc 1.97.1 for aarch64-apple-darwin.
- Rust: 1 passed. Real native Dart suites: 16 passed, no skips, exit 0.
- Verified the CI environment-file export with a second successful run.
- Logs: /tmp/n42-falcon-native-b68.log and /tmp/n42-falcon-ci-env-b68.log.
- Local dylib SHA-256: a2befdb8ed3e94333c87ded191fcad1279956c79c4e8dd139803c438587f3349.
- The network suite uses synthetic RPC responses and secure-storage mocks with
  actual native signatures. It does not submit to a node or validate device
  keychain/keystore behavior. Linux CI execution remains to be observed remotely.
