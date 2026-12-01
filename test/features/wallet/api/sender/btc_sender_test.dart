import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/sender/btc_sender.dart';

void main() {
  group('BtcSender.estimatedInputVBytes', () {
    test('SegWit v0 inputs are ~68 vB (BTC, LTC, testnets)', () {
      for (final a in [
        'bc1qjaxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxvd9q',
        'tb1qxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
        'ltc1qxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
        'BC1QUPPERCASE',
      ]) {
        expect(BtcSender.estimatedInputVBytes(a), 68, reason: a);
      }
    });

    test('Taproot inputs are ~58 vB', () {
      expect(BtcSender.estimatedInputVBytes('bc1pxxxxxxxx'), 58);
      expect(BtcSender.estimatedInputVBytes('tb1pxxxxxxxx'), 58);
    });

    test('legacy P2PKH (BTC/LTC/DOGE/DASH/BCH) stays 148 B', () {
      for (final a in [
        '1BoatSLRHtKNngkdXEeobR76b53LETtpyT',
        'LVg2kJoFNg45Nbpy53h7Fe1wKyeXVRhMH9',
        'D9kkaSR3e4uFm9oru7t196ULzd8hHHNfMj',
        'XpESxaUmonkq8RaLLp46Brx2K39ggQe226',
      ]) {
        expect(BtcSender.estimatedInputVBytes(a), 148, reason: a);
      }
    });
  });
}
