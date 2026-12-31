import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:n42_wallet/core/error/exceptions.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/core/wallet_sdk/wallet_key_manager.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  for (final bits in [128, 256]) {
    testWidgets('Keystore preserves a $bits-bit wallet and its imported key', (
      tester,
    ) async {
      final sdk = Trustdart();
      final manager = WalletKeyManager(sdk);
      const path = "m/44'/60'/0'/0/0";
      final random = Random.secure();
      final password = List.generate(20, (_) => random.nextInt(10)).join();
      final words = await sdk.generateMnemonic(length: bits);
      expect(words.split(' ').length, bits == 128 ? 12 : 24);
      expect(await sdk.checkMnemonic(words), isTrue);
      expect(await sdk.checkMnemonic('$words invalid'), isFalse);
      final original = await sdk.generateAddress(
        'ETH',
        path,
        'legacy',
        mnemonic: words,
      );
      final address = original['legacy'] as String;
      expect(await sdk.validateAddress('ETH', address), isTrue);
      final backup = await manager.exportKeystore(
        coin: 'ETH',
        path: path,
        addressType: 'legacy',
        passphrase: password,
        mnemonic: words,
      );
      final recovered = await manager.importFromKeystore(
        keyStore: backup,
        coin: 'ETH',
        passphrase: password,
      );
      expect(
        recovered.address == address,
        isTrue,
        reason: 'HD backup changed the account',
      );
      expect(recovered.privateKey.isNotEmpty, isTrue);
      final imported = await sdk.generateAddress(
        'ETH',
        path,
        'legacy',
        pk: recovered.privateKey,
      );
      expect(
        imported['legacy'] == address,
        isTrue,
        reason: 'Private key import changed the account',
      );
      final copy = await manager.exportKeystore(
        coin: 'ETH',
        path: path,
        addressType: 'legacy',
        passphrase: password,
        privateKey: recovered.privateKey,
      );
      for (final invalid in [('{}', password), (copy, '${password}x')]) {
        await expectLater(
          manager.importFromKeystore(
            keyStore: invalid.$1,
            coin: 'ETH',
            passphrase: invalid.$2,
          ),
          throwsA(isA<WalletException>()),
        );
      }
      final restored = await manager.importFromKeystore(
        keyStore: copy,
        coin: 'ETH',
        passphrase: password,
      );
      expect(
        restored.address == address &&
            restored.privateKey == recovered.privateKey,
        isTrue,
        reason: 'Re-export changed the imported account',
      );
    });
  }
}
