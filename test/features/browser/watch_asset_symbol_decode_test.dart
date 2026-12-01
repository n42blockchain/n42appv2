import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/browser/handler/dapp_request_handler.dart';

String _word(int v) => v.toRadixString(16).padLeft(64, '0');

void main() {
  group('decodeAbiStringOrBytes32', () {
    test('decodes an ABI string (USDC)', () {
      final usdc = '0x${_word(32)}${_word(4)}${'55534443'.padRight(64, '0')}';
      expect(decodeAbiStringOrBytes32(usdc), 'USDC');
    });

    test('decodes a legacy bytes32 symbol (MKR)', () {
      expect(
        decodeAbiStringOrBytes32('0x${'4d4b52'.padRight(64, '0')}'),
        'MKR',
      );
    });

    test('rejects empty, truncated and oversized results', () {
      expect(() => decodeAbiStringOrBytes32('0x'), throwsFormatException);
      expect(() => decodeAbiStringOrBytes32(null), throwsFormatException);
      final huge = '0x${_word(32)}${_word(1000)}${'00' * 32}';
      expect(() => decodeAbiStringOrBytes32(huge), throwsFormatException);
    });
  });
}
