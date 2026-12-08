import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/transaction_api.dart';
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
}
