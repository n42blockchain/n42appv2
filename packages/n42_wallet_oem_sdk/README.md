# N42 OEM Wallet SDK contract

This package defines the small API that an OEM app may use. Version `0.2.0`
contains no Flutter, RPC, native wallet-core, or private-key implementation.

The host wallet must implement `OemWalletClient` and keep signing, secure
storage, RPC access, and provider credentials inside the host process.

The transfer request requires an explicit chain ID, a caller-generated
idempotency key, and a positive integer amount in base units. The host must
validate the request against its client allowlist before showing approval or
signing. Errors use stable error codes and state whether a retry is safe.

This package is a contract boundary. It is not proof that a production
provider, payment service, chain RPC, or native wallet implementation is
configured.

## Supported contract

The host advertises the capabilities it has enabled. An OEM must check the
capability before calling an operation.

| Capability | Contract | Private key access |
| --- | --- | --- |
| `account` | Read the active address for one allowed chain | Never exposed |
| `balance` | Read one asset balance in base units | Never exposed |
| `tokenTransfer` | Submit an explicitly chained transfer | Host-only signing |
| `receiveQr` | Build a receive URI for an active account | Never exposed |

`OemTransferRequest.requestId` must be reused for a retry of the same user
action. The host must return the original result for a duplicate request. A new
user action must use a new ID.

## Minimal Dart host implementation

```dart
class HostWalletClient implements OemWalletClient {
  @override
  final config = OemWalletConfig(
    clientId: 'partner.example',
    allowedChainIds: {94},
  );

  @override
  final capabilities = <OemWalletCapability>{
    OemWalletCapability.account,
    OemWalletCapability.balance,
    OemWalletCapability.tokenTransfer,
    OemWalletCapability.receiveQr,
  };

  @override
  Future<OemTransferResult> transfer(OemTransferRequest request) async {
    request.validate(config);
    // Resolve the requestId in a durable idempotency store before signing.
    // Keep the signer and private key inside this host implementation.
    throw UnimplementedError('connect the reviewed host wallet here');
  }
}
```

The example intentionally does not provide a fake successful transfer.
