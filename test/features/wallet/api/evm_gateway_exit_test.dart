import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final previousOverrides = HttpOverrides.current;
  setUpAll(() => HttpOverrides.global = null);
  tearDownAll(() => HttpOverrides.global = previousOverrides);

  const coin = 'EVM_FIXTURE';
  const address = '0x1111111111111111111111111111111111111111';
  final hash = '0x${'4' * 64}';

  test(
    'built-in EVM wallet calls use the selected network without the gateway',
    () async {
      final requests = <List<Object>>[];
      Future<String> serve(String network) async {
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        addTearDown(() => server.close(force: true));
        server.listen((request) async {
          final body =
              jsonDecode(await utf8.decoder.bind(request).join()) as Map;
          final method = body['method'] as String;
          requests.add(['$network:$method', body['params'] as List]);
          final result = switch (method) {
            'eth_getBalance' => network == 'main' ? '0x101' : '0x102',
            'eth_getTransactionCount' => '0x3',
            'eth_sendRawTransaction' => hash,
            _ => null,
          };
          request.response.headers.contentType = ContentType.json;
          request.response.write(
            jsonEncode({'id': body['id'], 'result': result}),
          );
          await request.response.close();
        });
        return 'http://127.0.0.1:${server.port}';
      }

      final urls = RequestUrl();
      urls.requestUrlMain1[coin] = {'rpc': await serve('main')};
      urls.requestUrlTest1[coin] = {'rpc': await serve('test')};
      addTearDown(() {
        urls.requestUrlMain1.remove(coin);
        urls.requestUrlTest1.remove(coin);
      });
      final api = TokenViewApi()..url = 'invalid://legacy/';
      expect(
        (await api.getBalanceEth(coin, address, '')).data,
        BigInt.from(257),
      );
      expect(
        (await api.getBalanceEth(coin, address, '', isTest: true)).data,
        BigInt.from(258),
      );
      expect(
        (await api.getTransactionCountEth(coin, address, netMode: 'test')).data,
        BigInt.from(3),
      );
      final pending = await api.getTransactionReceiptEth(
        coin,
        hash,
        isTest: true,
      );
      expect(pending.error, isFalse);
      expect(pending.data, isNull);
      expect((await api.sendTxEth(coin, '0xc0', 'test')).data, hash);
      expect(requests, [
        [
          'main:eth_getBalance',
          [address, 'latest'],
        ],
        [
          'test:eth_getBalance',
          [address, 'latest'],
        ],
        [
          'test:eth_getTransactionCount',
          [address, 'pending'],
        ],
        [
          'test:eth_getTransactionReceipt',
          [hash],
        ],
        [
          'test:eth_sendRawTransaction',
          ['0xc0'],
        ],
      ]);
    },
  );
}
