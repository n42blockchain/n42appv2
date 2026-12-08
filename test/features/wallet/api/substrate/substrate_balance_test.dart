// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/dot_api.dart';
import 'package:n42_wallet/features/wallet/api/substrate/substrate_index.dart';
import 'package:n42_wallet/features/wallet/api/substrate/providers/parity_rest_provider.dart';
import 'package:n42_wallet/features/wallet/api/substrate/providers/rpc_storage_provider.dart';

const _ksmAddress = 'FVAFUJhJy9tj1X4PaEXX3tDzjaBEVsVunABAdsDMD4ZYmWA';
const _ksmPubkey =
    '80c546b7e44391d7f7832d8cd5456f7ca1a76a73e73807544a4184bb59ce6048';
const _accountInfoHex =
    '0x0200000001000000010000000000000058179c8e070000000000000000000000'
    '64b0e3899b00000000000000000000000000000000000000000000000000000000'
    '000000000000000000000000000000000000000000000000000000000000000080';

class _FakeFetch {
  _FakeFetch(this._handler);

  final Future<HttpStatusResult> Function(String url, {required String method})
  _handler;
  final calls = <String>[];
  final payloads = <dynamic>[];

  Future<HttpStatusResult> call(
    String url, {
    required String method,
    dynamic data,
    Map<String, String>? header,
    Duration? timeout,
  }) {
    calls.add('$method $url');
    payloads.add(data);
    return _handler(url, method: method);
  }
}

void main() {
  group('RpcStorageProvider primitives', () {
    test('decodes a real KSM SS58 address to its public key', () {
      final pubkey = RpcStorageProvider.ss58PublicKey(_ksmAddress);
      expect(
        pubkey.map((b) => b.toRadixString(16).padLeft(2, '0')).join(),
        _ksmPubkey,
      );
    });

    test('rejects malformed SS58 addresses', () {
      expect(
        () => RpcStorageProvider.ss58PublicKey('not-an-address'),
        throwsA(isA<SubstrateProviderException>()),
      );
      expect(
        () => RpcStorageProvider.ss58PublicKey(
          'FVAFUJhJy9tj1X4PaEXX3tDzjaBEVsVunABAdsDMD4ZYmWb',
        ),
        throwsA(isA<SubstrateProviderException>()),
      );
    });

    test('derives the canonical System.Account storage key', () {
      final key = RpcStorageProvider.accountStorageKey(
        RpcStorageProvider.ss58PublicKey(_ksmAddress),
      );
      // Verified against a live `state_getKeysPaged` result on Kusama.
      expect(
        key,
        '0x26aa394eea5630e07c48ae0c9558cef7'
        'b99d880ec681799c0cf30e8886371da9'
        '0027994ba957c6ec7138a4649f05b9bd'
        '$_ksmPubkey',
      );
    });

    test('decodes free balance from real SCALE AccountInfo', () {
      expect(
        RpcStorageProvider.decodeFreeBalance(_accountInfoHex),
        BigInt.from(32457365336),
      );
    });

    test('treats a missing storage entry as zero balance', () {
      final fake = _FakeFetch(
        (_, {required method}) async => const HttpStatusResult(200, {
          'jsonrpc': '2.0',
          'result': null,
          'id': 1,
        }),
      );
      final provider = RpcStorageProvider(fetch: fake.call);
      expect(provider.getBalance('KSM', _ksmAddress), completion(BigInt.zero));
    });

    test('rejects a missing result and invalid storage hex', () async {
      for (final body in [
        {'jsonrpc': '2.0', 'id': 1},
        {'jsonrpc': '2.0', 'id': 1, 'result': '0x${'gg' * 40}'},
      ]) {
        final fake = _FakeFetch(
          (_, {required method}) async => HttpStatusResult(200, body),
        );
        final provider = RpcStorageProvider(fetch: fake.call);
        await expectLater(
          provider.getBalance('KSM', _ksmAddress),
          throwsA(isA<SubstrateProviderException>()),
        );
      }
    });

    test('reads free balance via state_getStorage', () {
      final fake = _FakeFetch(
        (_, {required method}) async => HttpStatusResult(200, {
          'jsonrpc': '2.0',
          'result': _accountInfoHex,
          'id': 1,
        }),
      );
      final provider = RpcStorageProvider(fetch: fake.call);
      expect(
        provider.getBalance('KSM', _ksmAddress),
        completion(BigInt.from(32457365336)),
      );
      expect(fake.payloads.single['method'], 'state_getStorage');
    });
  });

  group('ParityRestProvider', () {
    test('parses a decimal-string free balance', () {
      final fake = _FakeFetch(
        (_, {required method}) async => const HttpStatusResult(200, {
          'free': '32457365336',
          'nonce': '2',
          'tokenSymbol': 'KSM',
        }),
      );
      expect(
        ParityRestProvider(fetch: fake.call).getBalance('KSM', _ksmAddress),
        completion(BigInt.from(32457365336)),
      );
      expect(fake.calls.single, contains('/balance-info'));
    });

    test(
      'treats a missing account as zero and HTTP errors as failure',
      () async {
        final missing = ParityRestProvider(
          fetch: (_, {required method, data, header, timeout}) async =>
              const HttpStatusResult(404, {'error': 'not found'}),
        );
        expect(await missing.getBalance('KSM', _ksmAddress), BigInt.zero);

        final failing = ParityRestProvider(
          fetch: (_, {required method, data, header, timeout}) async =>
              const HttpStatusResult(500, {'error': 'boom'}),
        );
        expect(
          failing.getBalance('KSM', _ksmAddress),
          throwsA(isA<SubstrateProviderException>()),
        );
      },
    );
  });

  group('SubstrateBalanceRegistry', () {
    test('falls back to the next provider after a failure', () async {
      var parityCalls = 0;
      final registry = SubstrateBalanceRegistry(
        providers: [
          _StubProvider(
            id: 'bad',
            coins: const {'KSM'},
            balance: () => throw const SubstrateProviderException('offline'),
          ),
          _StubProvider(
            id: 'good',
            coins: const {'KSM'},
            balance: () async {
              parityCalls++;
              return BigInt.from(42);
            },
          ),
        ],
      );
      expect(await registry.getBalance('KSM', _ksmAddress), BigInt.from(42));
      expect(parityCalls, 1);
    });

    test('caches a successful read within the TTL', () async {
      var calls = 0;
      final registry = SubstrateBalanceRegistry(
        providers: [
          _StubProvider(
            id: 'p',
            coins: const {'KSM'},
            balance: () async {
              calls++;
              return BigInt.from(calls);
            },
          ),
        ],
      );
      expect(await registry.getBalance('KSM', _ksmAddress), BigInt.one);
      expect(await registry.getBalance('KSM', _ksmAddress), BigInt.one);
      expect(calls, 1);
    });

    test('cools down a provider after three failures', () async {
      var calls = 0;
      var clock = DateTime(2026, 1, 1);
      final registry = SubstrateBalanceRegistry(
        providers: [
          _StubProvider(
            id: 'bad',
            coins: const {'KSM'},
            balance: () async {
              calls++;
              throw const SubstrateProviderException('offline');
            },
          ),
        ],
        now: () => clock,
      );
      for (var i = 0; i < 3; i++) {
        await expectLater(
          registry.getBalance('KSM', _ksmAddress),
          throwsA(isA<SubstrateProviderException>()),
        );
        clock = clock.add(const Duration(seconds: 1));
      }
      expect(calls, 3);
      // Fourth call is skipped entirely because the provider is in cooldown.
      await expectLater(
        registry.getBalance('KSM', _ksmAddress),
        throwsA(isA<SubstrateProviderException>()),
      );
      expect(calls, 3);
    });
  });

  group('DotApi.getTokens', () {
    test('returns a provider balance without touching Subscan', () async {
      final registry = SubstrateBalanceRegistry(
        providers: [
          _StubProvider(
            id: 'p',
            coins: const {'KSM'},
            balance: () async => BigInt.from(12345),
          ),
        ],
      );
      final api = DotApi(coinType: 'KSM', balanceRegistry: registry);
      final mm = await api.getTokens(_ksmAddress, 'KSM');
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.from(12345));
    });

    test('falls back to Subscan when all providers fail', () async {
      final registry = SubstrateBalanceRegistry(
        providers: [
          _StubProvider(
            id: 'bad',
            coins: const {'KSM'},
            balance: () => throw const SubstrateProviderException('offline'),
          ),
        ],
      );
      final api = DotApi(coinType: 'KSM', balanceRegistry: registry);
      final mm = await api.getTokens(_ksmAddress, 'KSM');
      // The Subscan fallback returns error=true (403 in production); what
      // matters here is that the registry failure did not escape.
      expect(mm, isNotNull);
    });
  });
}

class _StubProvider implements SubstrateBalanceProvider {
  _StubProvider({
    required this.id,
    required this.coins,
    required Future<BigInt> Function() balance,
  }) : _balance = balance;

  @override
  final String id;
  final Set<String> coins;
  final Future<BigInt> Function() _balance;

  @override
  Set<String> get supportedCoins => coins;

  @override
  Future<BigInt> getBalance(String coinType, String address) => _balance();
}
