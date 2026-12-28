# N42 OEM Wallet SDK

Version 0.3.0 defines the integration boundary for third-party
apps. The implementation lives in `packages/n42_wallet_oem_sdk`.

## Goals

- Let an OEM app read an account and a balance.
- Let an OEM app request an ERC-20 or native transfer with explicit chain data.
- Let an OEM app build a receive QR URI.
- Keep key storage, signing, RPC credentials, and provider tokens in the host
  wallet.
- Allow the host to disable a capability without changing the OEM app.

The package is a contract. The N42 app has not yet claimed that a production
`OemWalletClient` adapter is wired. A partner must receive a separately tested
host adapter and environment configuration.

## API rules

### Configuration

`OemWalletConfig` requires a non-empty `clientId` and a non-empty allowlist of
positive EVM chain IDs. The host must reject a request for a chain outside the
allowlist. Do not infer a chain from an asset symbol.

### Account and balance

All account and balance calls carry a chain ID. A balance amount is a decimal
integer string in base units. The SDK does not use `double` for money values.
The asset identifier must be resolved by the host against the exact chain.

### Transfer

`OemTransferRequest` carries:

- `requestId`, a stable idempotency key from the OEM app
- `chainId`, which must be in the host allowlist
- `asset`, resolved by the host on that chain
- `recipient`, validated by the host for that chain
- `amountBaseUnits`, a positive integer string
- optional `memo`, limited to 256 characters

The host must validate the request, show the user a review screen, sign only in
the host wallet, broadcast through the selected chain service, and reconcile
the final receipt. A payment-provider success response is not an on-chain
confirmation.

Retries of the same user action must reuse `requestId`. The host must persist
the request state before signing and return the stored result for a duplicate.
The host must never sign a second transaction because an OEM request timed out.

### Errors

`OemWalletException` has a stable `OemWalletErrorCode` and a `retryable` flag.
The host must not place RPC URLs, access tokens, private keys, or upstream
responses in the message. `duplicateRequest` may return the stored result.
`providerUnavailable` may be retried with the same request ID. `rejected` must
not be retried without a new user approval.

## Integration examples

### Flutter

Add the package as a path or hosted dependency. Check `capabilities` before
rendering an entry point, call `request.validate(config)` before approval, and
keep the implementation in the wallet host process.

### Swift and Kotlin

Use the same JSON contract at the platform boundary. The native wrapper should
expose only the four capabilities and the fields above. It must not expose a
seed, private key, raw signer, RPC credential, or static proxy token. Map the
stable error code to a native enum instead of matching localized text.

The SDK examples in `example/Transfer.swift` and `example/Transfer.kt`
encode a synthetic ERC-20 request using Foundation and Gson. Run each
program, save its stdout in swift.json or kotlin.json, then run
`dart run example/check_transfer.dart swift.json kotlin.json` from the
package. The example exercises an amount above JavaScript's exact integer
range. The amount must remain a decimal string throughout.

Use `OemTransferRequest.fromJson` at the native boundary. Only the six
request fields are accepted. Use `native` or the exact token address for
the asset and a nonzero 20-byte recipient. Amounts must be canonical
positive uint256 strings without leading zeros. The host owns the account,
token allowlist, nonce, gas quote, identity checks and approval.

## Release acceptance

Before a partner build is distributed, record the following evidence.

| Check | Required result |
| --- | --- |
| SDK version and host adapter | Exact match and source commit recorded |
| Capability negotiation | Unsupported buttons are hidden or disabled |
| Chain allowlist | Foreign chain request rejected before signing |
| Amount precision | Decimal strings and zero values rejected |
| Duplicate request | Same ID never creates two broadcasts |
| Retry recovery | Timeout retry returns the original request state |
| Account isolation | OEM cannot read seed or private key |
| Receipt reconciliation | UI does not show success before chain confirmation |
| Configuration | Bundle ID, package ID, chain ID and endpoints match the partner |
| Device tests | At least one iOS and one Android device per partner |

## Host payment integration

`lib/features/wallet/policy/oem_payment_host.dart` is an opt-in host adapter
for transfers. It is not registered as a public RPC or automatic signing endpoint.
Use a host-controlled encrypted database and call `OemPaymentHost.initialize`
before installing a `SigningPolicy` through `SigningPolicyAdmin`. Use a stable
scope per client, account, network and asset. Setting periodSeconds to 86400
enforces a rolling 24-hour limit. Changing the scope resets its history.

The host binds verified identities and a quorum, supplies fee and nonce data,
and checks the current session and recovery or revocation state in isActive.
The review callback must authenticate people for the exact displayed request
and transaction. It returns distinct canonical IDs. The requester never counts.
The host signer must sign only the reviewed transaction. Keep all callbacks
and database access inside the trusted wallet. An OEM or agent may only
propose a request. No enterprise identity service is included.

The reservation survives a signing failure. Reconcile this case with the
signer before any further action. The host stores a transaction hash before
broadcast, an intent digest and reviewer IDs. After a lost acknowledgment
call reconcile with the original request. This checks the chain, transaction,
canonical block, transfer log for tokens, and confirmation depth using the
wallet receipt verifier. A false result leaves the transfer unconfirmed.
A confirmed result is a local record at the configured depth. The adapter
does not monitor later reorganizations. The local records do not form
a complete enterprise audit trail.

The host tests use simulated approvals, signing, broadcast and RPC. They
do not prove production service delivery or hardware wallet acceptance.
