import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';

const _btc = 'https://mempool.space/api';
const _doge = 'https://dogechain.com/api/v1';
const _blockCypher = 'https://api.blockcypher.com/v1/doge/main';
final _hash = 'a' * 64;

void main() {
  test('BTC fee uses the public mempool estimate in sat/vB', () async {
    final api = TokenViewApi(
      utxoFetch: (url, {required method, data, header, timeout}) async {
        expect(url, '$_btc/v1/fees/recommended');
        expect(method, 'GET');
        return const HttpStatusResult(200, {'halfHourFee': 12});
      },
    )..url = 'invalid://legacy/';
    final result = await api.getGasFeeBtc();
    expect(result.error, isFalse);
    expect(result.data, 12);
  });

  test('BTC and DOGE direct index failures are surfaced', () async {
    final requests = <String>[];
    final api = TokenViewApi(
      utxoFetch: (url, {required method, data, header, timeout}) async {
        requests.add(url);
        return const HttpStatusResult(503, null);
      },
    )..url = 'invalid://legacy/';
    final btc = await api.getBalanceBtc('BTC', 'btc-address');
    final doge = await api.getUTXOBtc('DOGE', 'doge-address');
    expect(btc.error, isTrue);
    expect(btc.data, 'BTC balance failed (status=503)');
    expect(doge.error, isTrue);
    expect(doge.data, 'DOGE UTXO failed (status=503)');
    expect(requests, [
      '$_btc/address/btc-address',
      '$_doge/address/unspent/doge-address',
    ]);
  });

  test('LTC and DASH index failures never call the legacy gateway', () async {
    final urls = <String>[];
    final api = TokenViewApi(
      utxoFetch: (url, {required method, data, header, timeout}) async {
        urls.add(url);
        return const HttpStatusResult(503, null);
      },
    )..url = 'invalid://legacy/';
    final ltc = await api.getBalanceBtc('LTC', 'ltc-address');
    final dash = await api.getUTXOBtc('DASH', 'dash-address');
    expect(ltc.data, 'LTC balance failed (status=503)');
    expect(dash.data, 'DASH UTXO failed (status=503)');
    expect(urls, [
      'https://litecoinspace.org/api/address/ltc-address',
      'https://insight.dash.org/insight-api/addr/dash-address/utxo',
    ]);
  });
  test('DOGE broadcast rejection is surfaced without legacy retry', () async {
    final api = TokenViewApi(
      utxoFetch: (url, {required method, data, header, timeout}) async {
        expect(url, '$_blockCypher/txs/push');
        expect(method, 'POST');
        return const HttpStatusResult(400, null);
      },
    )..url = 'invalid://legacy/';
    final result = await api.sendTxBtc('DOGE', '00');
    expect(result.error, isTrue);
    expect(result.data, 'DOGE broadcast failed (status=400)');
  });

  test(
    'pending confirmations are explicit and use the exact network',
    () async {
      final api = TokenViewApi(
        utxoFetch: (url, {required method, data, header, timeout}) async {
          expect(method, 'GET');
          if (url == '$_btc/tx/$_hash/status') {
            return const HttpStatusResult(200, {'confirmed': false});
          }
          expect(url, '$_blockCypher/txs/$_hash?limit=1');
          return HttpStatusResult(200, {'hash': _hash, 'confirmations': 4});
        },
      )..url = 'invalid://legacy/';
      final btc = await api.getTxConfirmation('BTC', _hash);
      final doge = await api.getTxConfirmation('DOGE', _hash);
      expect(btc.error, isFalse);
      expect(btc.data, 0);
      expect(doge.error, isFalse);
      expect(doge.data, 4);
    },
  );

  test('an unknown Bitcoin-family coin cannot use another network', () async {
    final api = TokenViewApi()..url = 'invalid://legacy/';
    final balance = await api.getBalanceBtc('BTG', 'address');
    expect(balance.error, isTrue);
    expect(balance.data, 'No UTXO provider for BTG');

    final testnet = await api.getUTXOBtc('BCH', 'address', isTest: true);
    expect(testnet.error, isTrue);
    expect(testnet.data, 'BCH testnet is unsupported');
  });
}
