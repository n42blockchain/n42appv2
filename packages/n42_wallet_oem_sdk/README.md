# N42 OEM Wallet SDK contract

This package defines the small API that an OEM app may use. It contains no
Flutter, RPC, native wallet-core, or private-key implementation.

The host wallet must implement `OemWalletClient` and keep signing, secure
storage, RPC access, and provider credentials inside the host process.

The transfer request requires an explicit chain ID and a positive integer
amount in base units. The host must validate the request against its client
allowlist before showing approval or signing. This package is a contract
boundary. It is not proof that a production provider or payment service is
configured.
