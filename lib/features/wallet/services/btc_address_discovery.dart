// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';

/// Activity of one address: confirmed + unconfirmed balance and whether it
/// was ever used.
typedef AddressActivity = ({int sats, bool used});

/// A funded address of the wallet other than the one the app manages.
class BtcFoundAddress {
  const BtcFoundAddress(this.path, this.address, this.sats);

  final String path;
  final String address;
  final int sats;
}

/// Finds BTC held on addresses of the same HD account that this wallet does
/// not show (it manages only `…/0/0` of the selected address type), e.g.
/// receive or change addresses created by Sparrow, Electrum or Ledger Live.
///
/// Read-only: it never moves funds. Scanning follows the BIP-44 gap limit
/// on both the receive (0) and change (1) chains.
class BtcAddressDiscovery {
  BtcAddressDiscovery({
    required this.deriveAddress,
    required this.lookup,
    this.gapLimit = 20,
    this.maxPerChain = 100,
  });

  /// Address at [path], or null when it cannot be derived.
  final Future<String?> Function(String path) deriveAddress;
  final Future<AddressActivity?> Function(String address) lookup;
  final int gapLimit;
  final int maxPerChain;

  /// Scans the account of [basePath] (e.g. `m/84'/0'/0'/0/0`), skipping
  /// [managedAddress]. Returns the funded addresses found.
  Future<List<BtcFoundAddress>> scan(
    String basePath,
    String managedAddress,
  ) async {
    final parts = basePath.split('/');
    if (parts.length != 6) return const [];
    final account = parts.sublist(0, 4).join('/');
    final found = <BtcFoundAddress>[];
    for (final chain in const [0, 1]) {
      var unused = 0;
      for (var i = 0; i < maxPerChain && unused < gapLimit; i++) {
        final path = '$account/$chain/$i';
        final address = await deriveAddress(path);
        if (address == null || address.isEmpty) break;
        final activity = await lookup(address);
        if (activity == null) return found; // API trouble: report what we have
        unused = activity.used ? 0 : unused + 1;
        if (activity.sats > 0 &&
            address.toLowerCase() != managedAddress.toLowerCase()) {
          found.add(BtcFoundAddress(path, address, activity.sats));
        }
      }
    }
    return found;
  }

  /// Scans several account roots of the same mnemonic (e.g. this app's
  /// former m/84'/1' path and BIP-84's m/84'/0'), de-duplicated by address.
  Future<List<BtcFoundAddress>> scanAll(
    Iterable<String> basePaths,
    String managedAddress,
  ) async {
    final seen = <String>{};
    final out = <BtcFoundAddress>[];
    for (final base in basePaths) {
      for (final f in await scan(base, managedAddress)) {
        if (seen.add(f.address.toLowerCase())) out.add(f);
      }
    }
    return out;
  }

  /// Discovery backed by the native key derivation and the Esplora API.
  static BtcAddressDiscovery live({
    required String mnemonic,
    required String addrType,
    bool isTest = false,
  }) {
    final api = RequestUrl().getUrl2(CoinType.BTC.name, 'api', isTest: isTest);
    return BtcAddressDiscovery(
      deriveAddress: (path) async {
        final m = await Trustdart().generateAddress(
          CoinType.BTC.name,
          path,
          addrType,
          mnemonic: mnemonic,
          isTest: isTest,
        );
        return m[addrType] as String?;
      },
      lookup: (address) => esploraActivity(api, address),
    );
  }

  /// `GET {api}address/{address}` (Esplora): funded − spent, chain + mempool.
  static Future<AddressActivity?> esploraActivity(
    String api,
    String address,
  ) async {
    try {
      final r = await BaseApi.requestEmptyH.get(
        '${api}address/$address',
        params: {},
      );
      if (r is! Map) return null;
      int sum(Object? stats, String key) =>
          stats is Map && stats[key] is int ? stats[key] as int : 0;
      final chain = r['chain_stats'];
      final pool = r['mempool_stats'];
      final sats =
          sum(chain, 'funded_txo_sum') -
          sum(chain, 'spent_txo_sum') +
          sum(pool, 'funded_txo_sum') -
          sum(pool, 'spent_txo_sum');
      final used = sum(chain, 'tx_count') + sum(pool, 'tx_count') > 0;
      return (sats: sats, used: used);
    } catch (_) {
      return null;
    }
  }
}
