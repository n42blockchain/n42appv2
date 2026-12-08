import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/transaction_api.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';
import 'package:n42_wallet/features/wallet/models/transaction/btc_tran_detail.dart';

void main() {
  test(
    'BTC history follows the Esplora cursor and preserves output values',
    () async {
      const owner = 'bc1owner';
      String txid(int height) => height.toRadixString(16).padLeft(64, '0');
      Map<String, dynamic> transaction(int height) => {
        'txid': txid(height),
        'status': {
          'confirmed': true,
          'block_height': height,
          'block_time': 1796719353,
        },
        'fee': 123,
        'vin': [
          {
            'txid': txid(500),
            'vout': 1,
            'prevout': {'scriptpubkey_address': 'sender', 'value': 2000},
          },
        ],
        'vout': [
          {
            'scriptpubkey_address': owner,
            'scriptpubkey': '0014',
            'value': 1877,
          },
        ],
      };

      final api = TransactionApi(
        utxoFetch: (url, {required method, data, header, timeout}) async {
          expect(method, 'GET');
          return switch (Uri.parse(url).path) {
            '/api/address/$owner/txs' => HttpStatusResult(200, [
              for (var height = 125; height >= 101; height--)
                transaction(height),
            ]),
            final path
                when path == '/api/address/$owner/txs/chain/${txid(101)}' =>
              HttpStatusResult(200, [transaction(100)]),
            '/api/blocks/tip/height' => const HttpStatusResult(200, '126'),
            _ => throw StateError('unexpected URL'),
          };
        },
      );
      final response = await api.getTransactionList(
        'BTC',
        owner,
        page: 2,
        pageSize: 25,
      );
      expect(response.error, isFalse);
      final detail = (response.data as List<BtcTranDetail>).single;
      expect(detail.hash, txid(100));
      expect(detail.confirmations, 27);
      expect(detail.outputs!.single.value, 1877);
      expect(detail.inputs!.single.addresses, ['sender']);
    },
  );

  test('DOGE address history keeps the full transaction and exact satoshis', () async {
    const owner = 'doge-owner';
    final tx = 'a' * 64;
    final api = TransactionApi(
      utxoFetch: (url, {required method, data, header, timeout}) async {
        expect(
          url,
          'https://api.blockcypher.com/v1/doge/main/addrs/$owner/full?limit=10',
        );
        return HttpStatusResult(200, {
          'address': owner,
          'txs': [
            {
              'hash': tx,
              'block_height': -1,
              'total': 123456789,
              'fees': 6,
              'confirmations': 0,
              'inputs': [
                {
                  'prev_hash': 'b' * 64,
                  'output_index': 1,
                  'output_value': 123456795,
                  'addresses': ['another-address'],
                },
              ],
              'outputs': [
                {
                  'addresses': [owner],
                  'value': 123456789,
                },
              ],
            },
          ],
        });
      },
    );
    final response = await api.getTransactionList('DOGE', owner);
    expect(response.error, isFalse);
    final detail = (response.data as List<BtcTranDetail>).single;
    expect(detail.hash, tx);
    expect(detail.confirmations, 0);
    expect(detail.total, 123456789);
    expect(detail.inputs!.single.outputValue, 123456795);
  });

  test(
    'DASH history and confirmations use the same Insight transaction ID',
    () async {
      const owner = 'X-owner';
      final tx = 'a' * 64;
      final wrongTx = 'b' * 64;
      final expected = <String>[
        '/insight-api/addrs/$owner/txs?from=1&to=2',
        '/insight-api/tx/$tx',
        '/insight-api/tx/$wrongTx',
      ];
      final calls = <String>[];
      Future<HttpStatusResult> fetch(
        String url, {
        required String method,
        Object? data,
        Map<String, String>? header,
        Duration? timeout,
      }) async {
        final uri = Uri.parse(url);
        expect(uri.host, 'insight.dash.org');
        calls.add(uri.hasQuery ? '${uri.path}?${uri.query}' : uri.path);
        if (uri.hasQuery) {
          return HttpStatusResult(200, {
            'items': [
              {
                'txid': tx,
                'confirmations': 11,
                'blockheight': 25,
                'blocktime': 1796719353,
                'vin': [
                  {'coinbase': '00'},
                ],
                'vout': [
                  {
                    'value': '0.41094511',
                    'scriptPubKey': {
                      'hex': '00',
                      'addresses': [owner],
                    },
                  },
                ],
              },
            ],
          });
        }
        return HttpStatusResult(200, {'txid': tx, 'confirmations': 11});
      }

      final response = await TransactionApi(utxoFetch: fetch)
          .getTransactionList('DASH', owner, page: 2, pageSize: 1);
      expect(response.error, isFalse);
      final detail = (response.data as List<BtcTranDetail>).single;
      expect(detail.hash, tx);
      expect(detail.total, 41094511);
      final api = TokenViewApi(utxoFetch: fetch);
      expect((await api.getTxConfirmation('DASH', tx)).data, 11);
      expect((await api.getTxConfirmation('DASH', wrongTx)).error, isTrue);
      expect(calls, expected);
    },
  );
}
