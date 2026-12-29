# Web3Auth Flutter 8.1.0 CocoaPods compatibility

Source is the official pub.dev `web3auth_flutter` 8.1.0 archive.
SHA-256 is `733a1f5057ab0f57e1bce7429a051623af9d983bcd54032ce8ad6c24e987177f`.

The only plugin change is to declare the official Web3Auth and FetchNodeDetails
dependencies in the iOS podspec. Dart and native plugin code stay upstream.
The host Podfile selects the corresponding upstream Swift SDK commits. The
FetchNodeDetails podspec corrects the stale 8.0.1 metadata in tag 9.0.1.

This override keeps the CocoaPods graph while the full app's SwiftPM migration
is pending. Remove it when the host can load the official plugin through SwiftPM.
