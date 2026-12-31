#!/usr/bin/env bash
set -euo pipefail

xcodebuild -version
compiler=$(xcrun swiftc --version)
printf '%s\n' "$compiler"
# WalletCoreSwiftProtobuf 4.11.2 was built with Swift 6.4.
if [[ ! "$compiler" =~ Swift\ version\ ([0-9]+)\.([0-9]+) ]] ||
   (( BASH_REMATCH[1] < 6 || (BASH_REMATCH[1] == 6 && BASH_REMATCH[2] < 4) )); then
  echo 'WalletCoreSwiftProtobuf 4.11.2 requires Swift 6.4 or newer.' >&2
  exit 1
fi
xcrun --sdk iphoneos --show-sdk-version
xcrun --sdk iphonesimulator --show-sdk-version
