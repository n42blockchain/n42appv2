import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:web3dart/web3dart.dart' show EthPrivateKey;
import 'package:n42_wallet/features/wallet/utils/wallet_backup_crypto.dart';

void main() {
  test(
    'one offline backup restores 100 distinct synthetic EVM accounts',
    () async {
      // Public deterministic test data. Never fund these accounts.
      final records = List.generate(
        100,
        (i) => <String, dynamic>{
          'walletName': 'fixture-$i',
          'privateKey': (i + 1).toRadixString(16).padLeft(64, '0'),
        },
      );
      final expected = List.generate(
        100,
        (i) => EthPrivateKey.fromInt(BigInt.from(i + 1)).address.with0x,
      );
      final blob = await WalletBackupCrypto.encrypt(
        records,
        'synthetic-backup-only',
      );
      final restored = await WalletBackupCrypto.decrypt(
        blob,
        'synthetic-backup-only',
      );
      final addresses = restored
          .map(
            (m) =>
                EthPrivateKey.fromHex(m['privateKey'] as String).address.with0x,
          )
          .toList();
      expect(addresses.toSet().length, 100);
      expect(addresses, expected);
      final altered = jsonDecode(blob) as Map<String, dynamic>;
      final bytes = base64Decode(altered['data'] as String);
      bytes[0] ^= 1;
      altered['data'] = base64Encode(bytes);
      await expectLater(
        WalletBackupCrypto.decrypt(
          jsonEncode(altered),
          'synthetic-backup-only',
        ),
        throwsA(isA<WalletBackupException>()),
      );
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  Map<String, dynamic> envelope() => {
    'app': 'N42Wallet',
    'version': 1,
    'kdf': 'pbkdf2-sha256',
    'iterations': 600000,
    'salt': base64Encode(List.filled(16, 0)),
    'iv': base64Encode(List.filled(16, 0)),
    'mac': base64Encode(List.filled(32, 0)),
    'data': base64Encode(List.filled(16, 0)),
  };

  for (final entry in <String, Object?>{
    'salt': 'not base64!',
    'iv': 12,
    'mac': null,
    'iterations': '600000',
  }.entries) {
    test('reports malformed ${entry.key} as a backup error', () async {
      final input = envelope()..[entry.key] = entry.value;
      await expectLater(
        WalletBackupCrypto.decrypt(jsonEncode(input), 'synthetic'),
        throwsA(isA<WalletBackupException>()),
      );
    });
  }
  for (final rounds in [-1, 0, WalletBackupCrypto.maxImportIterations + 1]) {
    test(
      'rejects unsupported derivation cost $rounds before deriving',
      () async {
        await expectLater(
          WalletBackupCrypto.decrypt(
            jsonEncode(envelope()..['iterations'] = rounds),
            'synthetic',
          ),
          throwsA(isA<WalletBackupException>()),
        );
      },
    );
  }
  for (final field in ['version', 'kdf']) {
    test('rejects unknown $field', () async {
      await expectLater(
        WalletBackupCrypto.decrypt(
          jsonEncode(envelope()..[field] = 'unknown'),
          'synthetic',
        ),
        throwsA(isA<WalletBackupException>()),
      );
    });
  }
  test('rejects oversized input before JSON parsing', () async {
    await expectLater(
      WalletBackupCrypto.decrypt(
        ' ' * (WalletBackupCrypto.maxBackupCharacters + 1),
        'synthetic',
      ),
      throwsA(isA<WalletBackupException>()),
    );
  });
  test(
    'current exports and legacy unlabeled envelopes still restore',
    () async {
      final wallets = <Map<String, dynamic>>[
        {
          'walletName': 'Synthetic recovery',
          'mnemonic': 'synthetic fixture only',
        },
      ];
      final exported = await WalletBackupCrypto.encrypt(
        wallets,
        'synthetic-password',
      );
      expect(
        await WalletBackupCrypto.decrypt(exported, 'synthetic-password'),
        wallets,
      );
      final legacy = jsonDecode(exported) as Map<String, dynamic>;
      legacy.remove('version');
      legacy.remove('kdf');
      expect(
        await WalletBackupCrypto.decrypt(
          jsonEncode(legacy),
          'synthetic-password',
        ),
        wallets,
      );
      await expectLater(
        WalletBackupCrypto.decrypt(exported, 'wrong-password'),
        throwsA(isA<WalletBackupException>()),
      );
    },
  );
}
