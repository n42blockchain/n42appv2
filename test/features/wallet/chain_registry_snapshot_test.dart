import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_url_registry.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

// Persist fingerprints only. The two registries intentionally have different
// order and defaults. Keep the order of chains and nested fields in the input.
Map<String, String> fingerprints(Map<String, dynamic> registry) => {
  for (final entry in registry.entries)
    entry.key: sha256.convert(utf8.encode(jsonEncode(entry.value))).toString(),
};

void main() {
  test('chain configuration and ordering match the migration baseline', () {
    final actual = {
      'catalog': fingerprints(allChainUrlMap),
      'wallet': fingerprints(chainUrlMap),
    };
    final baseline = jsonDecode(
      File('test/features/wallet/chain_registry_snapshot.json')
          .readAsStringSync(),
    ) as Map<String, dynamic>;
    for (final registry in actual.entries) {
      final expected = baseline[registry.key] as Map<String, dynamic>;
      expect(
        registry.value.keys,
        orderedEquals(expected.keys),
        reason: registry.key,
      );
      for (final chain in registry.value.entries) {
        if (registry.key == 'wallet' &&
            chain.key == 'N' &&
            const bool.hasEnvironment('N42_TESTNET_RPC')) {
          // Only the two service_test entries are build-time overrides.
          final config = jsonDecode(jsonEncode(chainUrlMap['N'])) as Map;
          final services = [
            config['baseInfo'],
            ...(config['mainnets'] as Map).values,
          ];
          for (final service in services) {
            expect(
              service['service_test'],
              const String.fromEnvironment('N42_TESTNET_RPC'),
            );
            service['service_test'] = 'https://testrpc2.n42.world';
          }
          expect(
            fingerprints({'N': config})['N'],
            expected['N'],
            reason: 'wallet/N',
          );
          continue;
        }
        expect(
          chain.value,
          expected[chain.key],
          reason: '${registry.key}/${chain.key}',
        );
      }
    }
  });
}
