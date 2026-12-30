import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/error/exceptions.dart';
import 'package:n42_wallet/core/wallet_sdk/wallet_key_manager.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('trustdart');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  test('native failures never log provider payloads', () async {
    final previous = debugPrint;
    final logs = <String?>[];
    debugPrint = (message, {wrapWidth}) => logs.add(message);
    addTearDown(() => debugPrint = previous);
    messenger.setMockMethodCallHandler(channel, (_) async {
      throw PlatformException(code: 'error', message: 'private-test-marker');
    });
    final core = Trustdart();
    expect(await core.generateMnemonic(), isEmpty);
    expect(await core.checkMnemonic('synthetic'), isFalse);
    expect(await core.signTransaction('ETH', '', {}), isEmpty);
    expect(logs.join(), isNot(contains('private-test-marker')));
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
  });

  group('WalletKeyManager', () {
    test(
      'importFromKeystore falls back to first non-empty address variant',
      () async {
        messenger.setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'getWalletInfoWithKeyStore') {
            return {
              'address': {'legacy': '', 'segwit': ' bc1qkeystoreaddress '},
              'privateKey': 'private-key',
            };
          }
          return null;
        });

        final info = await WalletKeyManager(Trustdart()).importFromKeystore(
          keyStore: '{"crypto":{}}',
          coin: 'BTC',
          passphrase: 'password',
        );

        expect(info.address, 'bc1qkeystoreaddress');
        expect(info.privateKey, 'private-key');
      },
    );

    test(
      'importFromKeystore rejects an address without a usable key',
      () async {
        for (final value in [null, '', '  ', 42]) {
          messenger.setMockMethodCallHandler(channel, (_) async {
            return {'address': 'address', 'privateKey': value};
          });
          await expectLater(
            WalletKeyManager(Trustdart()).importFromKeystore(
              keyStore: '{}',
              coin: 'ETH',
              passphrase: 'password',
            ),
            throwsA(isA<WalletException>()),
          );
        }
      },
    );

    test('getKeyPair rejects malformed native payloads', () async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'getPrivateKeyAndPublicKey') {
          return 'private-only';
        }
        return null;
      });

      await expectLater(
        WalletKeyManager(Trustdart())
            .getKeyPair(coin: 'ETH', path: "m/44'/60'/0'/0/0"),
        throwsA(
          isA<WalletException>().having(
            (e) => e.code,
            'code',
            'KEY_PAIR_DERIVATION_FAILED',
          ),
        ),
      );
    });
  });
}
