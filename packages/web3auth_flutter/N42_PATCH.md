# Web3Auth Flutter 8.0.1 CocoaPods compatibility

Source is the official pub.dev `web3auth_flutter` 8.0.1 archive.
SHA-256 is `f4ac6ecbf6f6517349e3ca56424553dc8e37e242f9d35204ceff7e5436b608ff`.

The only plugin change is to declare the official Web3Auth and FetchNodeDetails
dependencies in the iOS podspec. Dart and native plugin code stay upstream.
The host Podfile selects the corresponding upstream Swift SDK tags. The
FetchNodeDetails podspec corrects the stale 8.0.1 metadata in tag 9.0.1.

This override keeps the CocoaPods graph while the full app's SwiftPM migration
is pending. Remove it when the host can load the official plugin through SwiftPM.
