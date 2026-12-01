import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/services/btc_rbf_service.dart';

const _me = 'bc1qja0hzy6e0h7l9ls7fjazkn2amnkyrsepkkvd9q';
const _them = 'bc1qxy2kgdygjrsqtzq2n0yrf2493p83kkfjhx0wlh';

Map<String, dynamic> _tx({
  bool confirmed = false,
  String inputOwner = _me,
  List<Map<String, dynamic>>? vout,
}) => {
  'txid': 'aa' * 32,
  'status': {'confirmed': confirmed},
  'fee': 1410,
  'weight': 561, // 141 vB → 10 sat/vB
  'vin': [
    {
      'txid': 'bb' * 32,
      'vout': 1,
      'prevout': <String, dynamic>{
        'scriptpubkey': '0014${'cc' * 20}',
        'scriptpubkey_address': inputOwner,
        'value': 100000,
      },
    },
  ],
  'vout':
      vout ??
      [
        {'scriptpubkey_address': _them, 'value': 60000},
        {'scriptpubkey_address': _me, 'value': 38590},
      ],
};

void main() {
  test('parses an own unconfirmed payment', () {
    final tx = BtcRbfService.parse(_tx(), _me)!;
    expect(tx.vsize, 141);
    expect(tx.feeRate, closeTo(10, 0.01));
    expect(tx.inputTotal, 100000);
    expect(tx.recipient, _them);
    expect(tx.recipientAmount, 60000);
    expect(tx.canSpeedUp, isTrue);
    expect(tx.utxos.single, {
      'txid': 'bb' * 32,
      'vout': 1,
      'value': '100000',
      'script': '0014${'cc' * 20}',
    });
  });

  test('confirmed or foreign-input transactions are not replaceable', () {
    expect(BtcRbfService.parse(_tx(confirmed: true), _me), isNull);
    expect(BtcRbfService.parse(_tx(inputOwner: _them), _me), isNull);
    expect(BtcRbfService.parse(null, _me), isNull);
  });

  test('Base58 input ownership is case sensitive', () {
    const owner = '1BoatSLRHtKNngkdXEeobR76b53LETtpyT';
    expect(
      BtcRbfService.parse(_tx(inputOwner: owner.toLowerCase()), owner),
      isNull,
    );
  });

  test('malformed prevout data never reaches the native signer', () {
    for (final prevout in [
      {'scriptpubkey': null, 'value': 100000},
      {'scriptpubkey': 'xx', 'value': 100000},
      {'scriptpubkey': '01', 'value': -1},
    ]) {
      final tx = _tx();
      (tx['vin'].single['prevout'] as Map).addAll(prevout);
      expect(BtcRbfService.parse(tx, _me), isNull);
    }
  });

  test('a batch payment can be cancelled but not sped up', () {
    final tx = BtcRbfService.parse(
      _tx(
        vout: [
          {'scriptpubkey_address': _them, 'value': 30000},
          {'scriptpubkey_address': 'bc1qother', 'value': 30000},
          {'scriptpubkey_address': _me, 'value': 38590},
        ],
      ),
      _me,
    )!;
    expect(tx.canSpeedUp, isFalse);
  });

  test('starting rate is above the original and the market', () {
    final tx = BtcRbfService.parse(_tx(), _me)!;
    expect(BtcRbfService.startingRate(tx, 3), 13); // 10 × 1.25 → 13
    expect(BtcRbfService.startingRate(tx, 40), 40);
  });

  test('BIP-125 fee rule: old fee + 1 sat/vB of the new size', () {
    final tx = BtcRbfService.parse(_tx(), _me)!; // old fee 1410
    expect(BtcRbfService.meetsReplacementFee(tx, 141, 11), isTrue); // 1551
    expect(BtcRbfService.meetsReplacementFee(tx, 141, 10), isFalse);
    // A smaller cancel tx needs a higher rate for the same absolute fee.
    expect(BtcRbfService.meetsReplacementFee(tx, 110, 13), isFalse); // 1430
    expect(BtcRbfService.meetsReplacementFee(tx, 110, 14), isTrue); // 1540
  });
}
