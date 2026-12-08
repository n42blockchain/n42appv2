import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/vet_api.dart';

void main() {
  const address = '0x7567d83b7b8d80addcb281a71d54fc7b3364ffed';

  VetApi apiFor(Future<dynamic> Function(String url) get) => VetApi(get: get);

  group('VetApi.getBalance', () {
    test('parses a hex wei balance into BigInt', () async {
      final api = apiFor(
        (_) async => {'balance': '0x8ac7230489e80000', 'energy': '0x0'},
      );
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.parse('8ac7230489e80000', radix: 16));
    });

    test('empty account zero balance is not an error', () async {
      final api = apiFor(
        (_) async => {'balance': '0x0', 'energy': '0x0', 'hasCode': false},
      );
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.zero);
    });

    test('parses a hex balance without 0x prefix', () async {
      final api = apiFor((_) async => {'balance': 'ff'});
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.from(255));
    });

    test('requests the account endpoint on the live mainnet origin', () async {
      final urls = <String>[];
      final api = apiFor((url) async {
        urls.add(url);
        return {'balance': '0x1'};
      });
      await api.getBalance(address, isTest: false);
      expect(urls.single, contains('mainnet.vechain.org'));
      expect(urls.single, isNot(contains('veblocks.net')));
      expect(urls.single, contains('/accounts/$address'));
    });

    test('uses testnet origin for isTest', () async {
      final urls = <String>[];
      final api = apiFor((url) async {
        urls.add(url);
        return {'balance': '0x1'};
      });
      await api.getBalance(address, isTest: true);
      expect(urls.single, contains('testnet.vechain.org'));
    });

    test('returns error for a malformed account response', () async {
      final api = apiFor((_) async => {'message': 'not found'});
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isTrue);
    });

    test('returns error for a non-hex balance', () async {
      final api = apiFor((_) async => {'balance': 'not-a-number'});
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isTrue);
    });

    test('returns error for an empty balance field', () async {
      final api = apiFor((_) async => {'balance': '0x'});
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isTrue);
    });

    test('returns error on transport failure', () async {
      final api = apiFor((_) async => throw Exception('network down'));
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isTrue);
    });
  });
}
