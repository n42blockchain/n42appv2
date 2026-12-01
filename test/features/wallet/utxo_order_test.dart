import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/utxo_order.dart';

void main() {
  test('mainnet BTC decimal strings are converted exactly', () {
    expect(utxoSats({'value': '0.00000546'}, isTest: false), 546);
    expect(utxoSats({'value': '1.23456789'}, isTest: false), 123456789);
    expect(utxoSats({'value': '0.00001'}, isTest: false), 1000);
  });

  test('testnet values are integer satoshis', () {
    expect(utxoSats({'value': 546}, isTest: true), 546);
  });

  test('largest UTXOs are selected first, postage-sized ones last', () {
    final ordered = utxosLargestFirst([
      {'txid': 'a', 'value': '0.00000546'},
      {'txid': 'b', 'value': '0.01000000'},
      {'txid': 'c', 'value': '0.00010000'},
    ], isTest: false);
    expect(ordered.map((u) => u['txid']), ['b', 'c', 'a']);
  });
}
