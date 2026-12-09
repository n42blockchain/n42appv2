import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/algo_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/algo_node_provider.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';

AlgoNodeProvider providerWith(AlgoFetch fetch) =>
    AlgoNodeProvider(fetch: fetch);

void main() {
  setUp(() => AlgoNodeProvider.resetBreakerForTest());
  tearDown(() => AlgoNodeProvider.resetBreakerForTest());

  test(
    'native balance uses healthy node and keeps balance/minBalance shape',
    () async {
      final api = AlgoApi(
        provider: providerWith((
          url, {
          required method,
          data,
          header,
          timeout,
        }) async {
          if (url.contains('v2/accounts/')) {
            return const HttpStatusResult(200, {
              'amount': 5000000,
              'min-balance': 100000,
            });
          }
          return const HttpStatusResult(null, null);
        }),
      );
      final m = await api.getBalance('ADDR', isTest: false);
      expect(m.error, isFalse);
      expect(m.data['balance'], BigInt.from(5000000));
      expect(m.data['minBalance'], BigInt.from(100000));
    },
  );

  test('native balance falls back when first node parked (200 HTML)', () async {
    final urls = <String>[];
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        urls.add(url);
        if (url.contains('algonode.cloud')) {
          return const HttpStatusResult(200, '<html>parked</html>');
        }
        return const HttpStatusResult(200, {'amount': 123, 'min-balance': 5});
      }),
    );
    final m = await api.getBalance('ADDR');
    expect(m.error, isFalse);
    expect(m.data['balance'], BigInt.from(123));
    expect(urls.length, 2);
  });

  test('ASA balance 404 becomes zero, not an error', () async {
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(404, {'message': 'asset not held'});
      }),
    );
    final m = await api.getBalance('ADDR', assetId: '999', isTest: false);
    expect(m.error, isFalse);
    expect(m.data['balance'], BigInt.zero);
    expect(m.data['code'], 404);
  });

  test('ASA balance parses asset-holding.amount', () async {
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(200, {
          'asset-holding': {'amount': 777},
        });
      }),
    );
    final m = await api.getBalance('ADDR', assetId: '999');
    expect(m.error, isFalse);
    expect(m.data['balance'], BigInt.from(777));
  });

  test('transaction params passed through for gas price', () async {
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(200, {
          'min-fee': 1000,
          'genesis-id': 'mainnet-v1.0',
          'genesis-hash': 'wGHE2Pwdvd7S12BL5FaOP20EGYesN73ktiC1qzkkit8=',
        });
      }),
    );
    final m = await api.getTransactionsParams(isTest: false);
    expect(m.error, isFalse);
    expect(m.data['min-fee'], 1000);
  });

  test('missing minimum balance does not become zero', () async {
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(200, {'amount': 1000000});
      }),
    );
    expect((await api.getBalance('ADDR')).error, isTrue);
  });

  test('502 falls back to the second node', () async {
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        if (url.contains('algonode.cloud')) {
          return const HttpStatusResult(502, {'message': 'Bad Gateway'});
        }
        return const HttpStatusResult(200, {
          'amount': 1000000,
          'min-balance': 100000,
        });
      }),
    );
    expect((await api.getBalance('ADDR')).error, isFalse);
  });

  test('mainnet parameters reject testnet genesis', () async {
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(200, {
          'min-fee': 1000,
          'genesis-id': 'testnet-v1.0',
          'genesis-hash': 'SGO1GKSzyE7IEPItTxCByw9x8FmnrCDexi9/cOUJOiI=',
        });
      }),
    );
    expect((await api.getTransactionsParams()).error, isTrue);
  });

  test('ALGO fee is min-fee x gas unit = 0.001 ALGO', () {
    const minFee = 1000; // microALGO, confirmed by the live params endpoint.
    final gas = BigInt.from(getCoinGas('ALGO'));
    expect(gas, BigInt.one);
    final total = BigInt.from(minFee) * gas;
    expect(total, BigInt.from(1000));
    expect(toEther(total.toString(), 6).toDouble(), closeTo(0.001, 1e-12));
  });

  test('all nodes down yields an error (never a fake zero balance)', () async {
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(null, null);
      }),
    );
    final m = await api.getBalance('ADDR');
    expect(m.error, isTrue);
  });

  test('broadcast returns txId and does not retry on a second node', () async {
    final calls = <String>[];
    final api = AlgoApi(
      provider: providerWith((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        calls.add(url);
        return const HttpStatusResult(200, {'txId': 'TXHASH'});
      }),
    );
    final m = await api.sendTx(Uint8List.fromList([1, 2, 3]));
    expect(m.error, isFalse);
    expect(m.data, 'TXHASH');
    expect(calls.length, 1);
  });
}
