import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/utils/btc_message_signer.dart';
import 'package:web3dart/web3dart.dart' show hexToBytes;

void main() {
  // bitcoinjs-message README vector: WIF
  // L4rK1yDtCWekvXuE6oXD9jCYfFNV2cWRpVuPLBcCU2z8TrisoyY1 (compressed).
  final key = Uint8List.fromList(
    hexToBytes(
      'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
    ),
  );
  const message = 'This is an example of a signed message.';
  const rs =
      '9L5yLFjti0QTHhPyFrZCT1V/MMnBtXKmoiKDZ78NDBjERki6ZTQZdSMCtkgoNmp17By9ItJr8o7ChX0XxY91nk=';

  test('P2PKH compressed matches the reference signature', () {
    expect(
      BtcMessageSigner.sign(
        privateKey: key,
        message: message,
        kind: BtcSigAddressKind.p2pkh,
      ),
      'H$rs',
    );
  });

  test('SegWit kinds only change the header byte', () {
    expect(
      BtcMessageSigner.sign(
        privateKey: key,
        message: message,
        kind: BtcSigAddressKind.p2shP2wpkh,
      ),
      'I$rs', // header 35
    );
    expect(
      BtcMessageSigner.sign(
        privateKey: key,
        message: message,
        kind: BtcSigAddressKind.p2wpkh,
      ),
      'J$rs', // header 39
    );
  });

  test('address kinds', () {
    expect(
      BtcMessageSigner.kindOf('bc1qja0hzy6e0h7l9ls7fjazkn2amnkyrsepkkvd9q'),
      BtcSigAddressKind.p2wpkh,
    );
    expect(
      BtcMessageSigner.kindOf('3J98t1WpEZ73CNmQviecrnyiWrnqRhWNLy'),
      BtcSigAddressKind.p2shP2wpkh,
    );
    expect(
      BtcMessageSigner.kindOf('1BoatSLRHtKNngkdXEeobR76b53LETtpyT'),
      BtcSigAddressKind.p2pkh,
    );
    expect(
      BtcMessageSigner.kindOf('LVg2kJoFNg45Nbpy53h7Fe1wKyeXVRhMH9'),
      BtcSigAddressKind.p2pkh,
    );
    expect(BtcMessageSigner.kindOf('bc1pxyz'), isNull); // Taproot: BIP-322
  });

  test('Litecoin uses its own prefix', () {
    expect(
      BtcMessageSigner.messageHash(message),
      isNot(
        BtcMessageSigner.messageHash(
          message,
          prefix: BtcMessageSigner.litecoinPrefix,
        ),
      ),
    );
  });
}
