import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/services/btc_address_discovery.dart';

void main() {
  BtcAddressDiscovery fake(
    Map<String, AddressActivity> activity, {
    List<String>? asked,
  }) => BtcAddressDiscovery(
    deriveAddress: (path) async => 'addr:$path',
    lookup: (a) async {
      asked?.add(a);
      return activity[a] ?? (sats: 0, used: false);
    },
    gapLimit: 3,
  );

  const base = "m/84'/0'/0'/0/0";

  test(
    'finds funds on receive and change addresses, not the managed one',
    () async {
      final found = await fake({
        "addr:m/84'/0'/0'/0/0": (sats: 1000, used: true), // managed
        "addr:m/84'/0'/0'/0/2": (sats: 5000, used: true),
        "addr:m/84'/0'/0'/1/0": (sats: 700, used: true),
      }).scan(base, "addr:m/84'/0'/0'/0/0");
      expect(found.map((f) => (f.path, f.sats)), [
        ("m/84'/0'/0'/0/2", 5000),
        ("m/84'/0'/0'/1/0", 700),
      ]);
    },
  );

  test('stops each chain after the gap limit of unused addresses', () async {
    final asked = <String>[];
    await fake({
      "addr:m/84'/0'/0'/0/1": (sats: 0, used: true), // used, emptied
    }, asked: asked).scan(base, 'x');
    // receive: 0 (unused), 1 (used → reset), 2, 3, 4 unused → stop.
    expect(asked.where((a) => a.contains("/0'/0/")), hasLength(5));
    expect(asked.where((a) => a.contains("/0'/1/")), hasLength(3));
  });

  test('API failure ends the scan without inventing balances', () async {
    final d = BtcAddressDiscovery(
      deriveAddress: (p) async => 'addr:$p',
      lookup: (_) async => null,
    );
    expect(await d.scan(base, 'x'), isEmpty);
  });

  test('malformed base path is ignored', () async {
    expect(await fake({}).scan("m/84'/0'", 'x'), isEmpty);
  });
}
