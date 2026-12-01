// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/features/wallet/services/btc_address_discovery.dart';

/// BTC native-SegWit derivation paths.
///
/// Until 2026-12 this app derived native SegWit at `m/84'/1'/0'/0/0`: coin
/// type 1 is the *testnet* coin type, so other wallets (Sparrow, Ledger,
/// Trust…) restoring the same mnemonic did not see those funds. New wallets
/// now use the BIP-84 path. Existing wallets keep the path stored with them,
/// and an import whose BTC history is on the old path keeps that path.
class BtcPathCompat {
  BtcPathCompat._();

  static const standardSegwitPath = "m/84'/0'/0'/0/0";
  static const legacyAppSegwitPath = "m/84'/1'/0'/0/0";

  /// The other account root to search for funds of the same mnemonic, or
  /// null when [path] is not one of the two native-SegWit roots.
  static String? alternateSegwitPath(String path) {
    if (path.startsWith("m/84'/1'/")) {
      return path.replaceFirst("m/84'/1'/", "m/84'/0'/");
    }
    if (path.startsWith("m/84'/0'/")) {
      return path.replaceFirst("m/84'/0'/", "m/84'/1'/");
    }
    return null;
  }

  /// Keep the old app path only when it has history and the standard path
  /// has none; on any doubt (lookup failed) use the standard path.
  static bool shouldKeepLegacyPath({
    required AddressActivity? legacy,
    required AddressActivity? standard,
  }) => legacy != null && legacy.used && standard != null && !standard.used;

  /// Decides the native-SegWit path for an imported mnemonic by checking on
  /// chain whether the old app path was used. Returns [legacyAppSegwitPath]
  /// or [standardSegwitPath].
  static Future<String> pathForImport({
    required Future<String?> Function(String path) deriveAddress,
    required Future<AddressActivity?> Function(String address) lookup,
  }) async {
    try {
      final legacyAddr = await deriveAddress(legacyAppSegwitPath);
      final standardAddr = await deriveAddress(standardSegwitPath);
      if (legacyAddr == null || standardAddr == null) {
        return standardSegwitPath;
      }
      final results = await Future.wait([
        lookup(legacyAddr),
        lookup(standardAddr),
      ]);
      return shouldKeepLegacyPath(legacy: results[0], standard: results[1])
          ? legacyAppSegwitPath
          : standardSegwitPath;
    } catch (_) {
      return standardSegwitPath;
    }
  }
}
