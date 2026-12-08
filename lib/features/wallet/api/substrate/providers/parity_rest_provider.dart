// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/features/wallet/api/substrate/substrate_index.dart';

/// Parity's public Substrate REST API. Free, no key, and backed by the
/// official relay-chain nodes. `GET /accounts/{id}/balance-info` returns the
/// native balance in planck as a decimal string.
///
/// Public instances (rate limited, not for heavy production use):
/// - Kusama: https://kusama-relay-rest-api.parity.io/v1
/// - Polkadot: https://polkadot-relay-rest-api.parity.io/v1
class ParityRestProvider implements SubstrateBalanceProvider {
  ParityRestProvider({SubstrateHttpFetch? fetch})
    : _fetch = fetch ?? defaultSubstrateFetch;

  final SubstrateHttpFetch _fetch;

  static const _timeout = Duration(seconds: 15);
  static const baseUrls = {
    'KSM': 'https://kusama-relay-rest-api.parity.io/v1',
    'DOT': 'https://polkadot-relay-rest-api.parity.io/v1',
  };

  @override
  String get id => 'parity-rest';

  @override
  Set<String> get supportedCoins => const {'KSM', 'DOT'};

  @override
  Future<BigInt> getBalance(String coinType, String address) async {
    final base = baseUrls[coinType.toUpperCase()];
    if (base == null) {
      throw SubstrateProviderException('No Parity REST host for $coinType');
    }
    final url = '$base/accounts/${Uri.encodeComponent(address)}/balance-info';
    final result = await _fetch(url, method: 'GET', timeout: _timeout);
    // A fresh account with no on-chain history has no balance entry; treat
    // both 404 and a missing field as zero rather than a provider failure.
    if (result.statusCode == 404) return BigInt.zero;
    if (result.statusCode != 200) {
      throw SubstrateProviderException(
        'Parity balance failed (status=${result.statusCode})',
        statusCode: result.statusCode,
      );
    }
    final body = result.jsonObject;
    if (body == null) {
      throw const SubstrateProviderException(
        'Parity balance response is not an object',
      );
    }
    final free = body['free'];
    if (free is String) return BigInt.tryParse(free) ?? BigInt.zero;
    if (free is int) return BigInt.from(free);
    // No free field (fresh/unfunded account) is simply zero.
    if (free == null) return BigInt.zero;
    throw const SubstrateProviderException(
      'Parity balance has no usable free value',
    );
  }
}
