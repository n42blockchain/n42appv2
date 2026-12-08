import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/egld_api.dart';

void main() {
  const address =
      'erd1qyu5wthldzr8wx5c9ucg8kjagg0jfs53s8nr3zpz3hypefsdd8ssycr6th';

  group('EgldApi.getBalance', () {
    test('parses a planck balance string into BigInt', () async {
      final api = EgldApi(
        get: (url) async => {'balance': '1675663640000000', 'nonce': 98},
      );
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.from(1675663640000000));
    });

    test('uses the testnet origin for isTest', () async {
      final urls = <String>[];
      final api = EgldApi(
        get: (url) async {
          urls.add(url);
          return {'balance': '100'};
        },
      );
      await api.getBalance(address, isTest: true);
      expect(urls.single, contains('testnet-api.multiversx.com'));
      expect(urls.single, contains('/accounts/$address'));
    });

    test('uses the mainnet origin by default', () async {
      final urls = <String>[];
      final api = EgldApi(
        get: (url) async {
          urls.add(url);
          return {'balance': '100'};
        },
      );
      await api.getBalance(address, isTest: false);
      expect(urls.single, contains('api.multiversx.com'));
      expect(urls.single, isNot(contains('testnet-api')));
    });

    test('returns error for a malformed account response', () async {
      final api = EgldApi(get: (url) async => {'message': 'not found'});
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isTrue);
    });

    test('returns error for a non-numeric balance', () async {
      final api = EgldApi(get: (url) async => {'balance': 'not-a-number'});
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isTrue);
    });

    test('returns error on transport failure', () async {
      final api = EgldApi(get: (url) async => throw Exception('network down'));
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isTrue);
    });

    test('accepts a numeric balance field', () async {
      final api = EgldApi(get: (url) async => {'balance': 42});
      final mm = await api.getBalance(address, isTest: false);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.from(42));
    });
  });
}
