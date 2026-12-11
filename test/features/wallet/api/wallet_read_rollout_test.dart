import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';

void main() {
  test(
    'catalog uses the deployed read API when the new route is missing',
    () async {
      final requests = <Uri>[];
      final api = TokenViewApi(
        walletRead: (uri) async {
          requests.add(uri);
          return requests.length == 1
              ? const HttpStatusResult(404, 'not found')
              : const HttpStatusResult(200, {
                  'code': 200,
                  'data': [
                    {
                      'chain_name': 'Dogecoin',
                      'coins': ['DOGE'],
                    },
                  ],
                });
        },
      )..url = 'https://legacy.example/wallet/';
      final reply = await api.getTokenListFullname('Dogecoin');
      expect(reply.error, isFalse);
      expect(reply.data, ['DOGE']);
      expect(requests.map((uri) => uri.queryParameters['chains']), [
        'Dogecoin',
        'Dogecoin',
      ]);
      expect(
        requests.last.toString(),
        'https://legacy.example/wallet/v1/chains/coins?chains=Dogecoin',
      );
    },
  );

  test(
    'wallet catalogs fall back to the deployed route on proxy 401',
    () async {
      for (final entry in [
        (
          read: (TokenViewApi api) => api.getChainListAll(),
          expectedPath: 'https://legacy.example/wallet/v2/chains/coins/v2',
          reply: const HttpStatusResult(200, {
            'code': 200,
            'data': [
              {'chain_name': 'Ethereum', 'coins': []},
            ],
          }),
        ),
        (
          read: (TokenViewApi api) => api.getTokenListFullname('Ethereum'),
          expectedPath: 'https://legacy.example/wallet/v1/chains/coins',
          reply: const HttpStatusResult(200, {
            'code': 200,
            'data': [
              {
                'chain_name': 'Ethereum',
                'coins': [
                  {'coin_name': 'USDT'},
                ],
              },
            ],
          }),
        ),
      ]) {
        final requests = <Uri>[];
        final api = TokenViewApi(
          walletRead: (uri) async {
            requests.add(uri);
            return requests.length == 1
                ? const HttpStatusResult(401, {'error': 'unauthorized'})
                : entry.reply;
          },
        )..url = 'https://legacy.example/wallet/';

      final reply = await entry.read(api);
      expect(reply.error, isFalse);
      expect(requests, hasLength(2));
      expect(requests.last.toString().split('?').first, entry.expectedPath);
      }
    },
  );

  test('auth error bodies also trigger the legacy fallback', () {
    for (final body in [
      {'error': 'unauthorized'},
      {'msg': 'Forbidden'},
    ]) {
      expect(
        TokenViewApi.shouldUseLegacyRead(HttpStatusResult(200, body)),
        isTrue,
      );
    }
    expect(
      TokenViewApi.shouldUseLegacyRead(const HttpStatusResult(403, null)),
      isTrue,
    );
  });

  test('genuine application errors never fall back', () {
    for (final result in [
      const HttpStatusResult(503, {'error': 'unavailable'}),
      const HttpStatusResult(200, {'code': 500, 'msg': 'boom'}),
      const HttpStatusResult(null, null),
    ]) {
      expect(TokenViewApi.shouldUseLegacyRead(result), isFalse);
    }
  });

  test('authoritative application errors do not fall back', () async {
    for (final first in [
      const HttpStatusResult(200, {'code': 404, 'data': null}),
      const HttpStatusResult(503, {'error': 'unavailable'}),
    ]) {
      var reads = 0;
      final api = TokenViewApi(
        walletRead: (uri) async {
          reads++;
          return first;
        },
      );
      expect((await api.getEnsResolve('name.eth')).error, isTrue);
      expect(reads, 1);
    }
  });

  test('ENS also falls back to the deployed route on proxy 401', () async {
    final requests = <Uri>[];
    final api = TokenViewApi(
      walletRead: (uri) async {
        requests.add(uri);
        return requests.length == 1
            ? const HttpStatusResult(401, {'error': 'unauthorized'})
            : const HttpStatusResult(200, {'code': 200, 'data': '0xabc'});
      },
    )..url = 'https://legacy.example/wallet/';
    final reply = await api.getEnsResolve('name.eth');
    expect(reply.error, isFalse);
    expect(reply.data, '0xabc');
    expect(requests, hasLength(2));
    expect(
      requests.last.toString(),
      'https://legacy.example/wallet/v1/ens/resolve?domain=name.eth',
    );
  });

  test(
    'Ethereum ENS rolls out without replacing one suffix with another',
    () async {
      final requests = <Uri>[];
      final api = TokenViewApi(
        walletRead: (uri) async {
          requests.add(uri);
          return requests.length == 1
              ? const HttpStatusResult(404, null)
              : const HttpStatusResult(200, {'code': 200, 'data': 'fixture'});
        },
      )..url = 'https://legacy.example/wallet/';
      final reply = await api.getEnsResolve('name.eth');
      expect(reply.data, 'fixture');
      expect(
        requests.last.toString(),
        'https://legacy.example/wallet/v1/ens/resolve?domain=name.eth',
      );

      requests.clear();
      expect((await api.getSnsResolve('name.sol')).error, isTrue);
      expect(requests, hasLength(1));
      expect(requests.single.queryParameters['domain'], 'name.sol');
    },
  );
}
