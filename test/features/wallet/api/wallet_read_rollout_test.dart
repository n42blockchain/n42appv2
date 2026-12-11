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
    'wallet catalogs keep proxy authorization failures authoritative',
    () async {
      for (final read in [
        (TokenViewApi api) => api.getChainListAll(),
        (TokenViewApi api) => api.getTokenListFullname('Ethereum'),
      ]) {
        for (final response in [
          const HttpStatusResult(401, {'error': 'unauthorized'}),
          const HttpStatusResult(403, {'error': 'forbidden'}),
          const HttpStatusResult(200, {'code': 401, 'msg': 'unauthorized'}),
        ]) {
          final requests = <Uri>[];
          final api = TokenViewApi(
            walletRead: (uri) async {
              requests.add(uri);
              return response;
            },
          )..url = 'https://legacy.example/wallet/';
          expect((await read(api)).error, isTrue);
          expect(requests, hasLength(1));
        }
      }
    },
  );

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

  test('ENS returns the proxy authorization failure', () async {
    final requests = <Uri>[];
    final api = TokenViewApi(
      walletRead: (uri) async {
        requests.add(uri);
        return const HttpStatusResult(401, {'error': 'unauthorized'});
      },
    )..url = 'https://legacy.example/wallet/';
    final reply = await api.getEnsResolve('name.eth');
    expect(reply.error, isTrue);
    expect(reply.data, 'unauthorized');
    expect(requests, hasLength(1));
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
