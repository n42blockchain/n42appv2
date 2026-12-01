import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/services/btc_address_discovery.dart';
import 'package:n42_wallet/features/wallet/services/btc_path_compat.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

void main() {
  const used = (sats: 0, used: true);
  const unused = (sats: 0, used: false);

  test('new wallets derive native SegWit on the BIP-84 path', () {
    final base = (chainUrlMap['BTC'] as Map)['baseInfo'] as Map;
    expect((base['path'] as Map)['segwit'], BtcPathCompat.standardSegwitPath);
  });

  test('old path is kept only when it has history and BIP-84 has none', () {
    expect(
      BtcPathCompat.shouldKeepLegacyPath(legacy: used, standard: unused),
      isTrue,
    );
    expect(
      BtcPathCompat.shouldKeepLegacyPath(legacy: used, standard: used),
      isFalse,
    );
    expect(
      BtcPathCompat.shouldKeepLegacyPath(legacy: unused, standard: unused),
      isFalse,
    );
    // Lookup failure → standard path, never a guess.
    expect(
      BtcPathCompat.shouldKeepLegacyPath(legacy: used, standard: null),
      isFalse,
    );
    expect(
      BtcPathCompat.shouldKeepLegacyPath(legacy: null, standard: unused),
      isFalse,
    );
  });

  Future<String> decide(Map<String, AddressActivity?> byPath) =>
      BtcPathCompat.pathForImport(
        deriveAddress: (p) async => 'addr:$p',
        lookup: (a) async => byPath[a.substring(5)],
      );

  test('an import with history only on the old path keeps it', () async {
    expect(
      await decide({
        BtcPathCompat.legacyAppSegwitPath: used,
        BtcPathCompat.standardSegwitPath: unused,
      }),
      BtcPathCompat.legacyAppSegwitPath,
    );
  });

  test('fresh or standard-path wallets use BIP-84', () async {
    expect(
      await decide({
        BtcPathCompat.legacyAppSegwitPath: unused,
        BtcPathCompat.standardSegwitPath: unused,
      }),
      BtcPathCompat.standardSegwitPath,
    );
    expect(await decide({}), BtcPathCompat.standardSegwitPath);
  });

  test('derivation errors fall back to BIP-84', () async {
    final path = await BtcPathCompat.pathForImport(
      deriveAddress: (_) async => throw StateError('native down'),
      lookup: (_) async => used,
    );
    expect(path, BtcPathCompat.standardSegwitPath);
  });

  test('alternate root swaps coin type 0 and 1 for native SegWit only', () {
    expect(
      BtcPathCompat.alternateSegwitPath("m/84'/1'/0'/0/0"),
      "m/84'/0'/0'/0/0",
    );
    expect(
      BtcPathCompat.alternateSegwitPath("m/84'/0'/0'/0/3"),
      "m/84'/1'/0'/0/3",
    );
    expect(BtcPathCompat.alternateSegwitPath("m/86'/0'/0'/0/0"), isNull);
    expect(BtcPathCompat.alternateSegwitPath("m/44'/0'/0'/0/0"), isNull);
  });

  test('scanning both roots finds funds on either, once each', () async {
    final d = BtcAddressDiscovery(
      deriveAddress: (p) async => 'addr:$p',
      lookup: (a) async => switch (a) {
        "addr:m/84'/0'/0'/0/0" => (sats: 1500, used: true),
        "addr:m/84'/1'/0'/1/0" => (sats: 300, used: true),
        _ => (sats: 0, used: false),
      },
      gapLimit: 2,
    );
    final found = await d.scanAll([
      "m/84'/1'/0'/0/0",
      "m/84'/0'/0'/0/0",
      "m/84'/1'/0'/0/0", // duplicate root
    ], "addr:m/84'/1'/0'/0/0");
    expect(found.map((f) => (f.path, f.sats)), [
      ("m/84'/1'/0'/1/0", 300),
      ("m/84'/0'/0'/0/0", 1500),
    ]);
  });
}
