// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'package:n42_wallet/core/passkey/passkey_credential.dart';
import 'package:n42_wallet/core/passkey/passkey_platform_adapter.dart';
import 'package:n42_wallet/core/passkey/passkey_service.dart';
import 'package:n42_wallet/core/security/secure_storage.dart';
import 'package:n42_wallet/features/wallet/aa/builder/passkey_signature_builder.dart';
import 'package:n42_wallet/features/wallet/aa/builder/signature_builder.dart';
import 'package:n42_wallet/features/wallet/aa/core/aa_config.dart';
import 'package:n42_wallet/features/wallet/aa/models/smart_account.dart';
import 'package:n42_wallet/features/wallet/aa/models/user_operation.dart';
import 'package:n42_wallet/features/wallet/aa/utils/user_op_hash.dart';

/// Signs AA UserOperations with the smart account’s bound Passkey.
class PasskeySignerProvider extends ChangeNotifier {
  final PasskeyService _passkeyService;

  bool _isSigning = false;
  bool get isSigning => _isSigning;

  String? _lastError;
  String? get lastError => _lastError;

  PasskeySignerProvider(this._passkeyService);

  Future<UserOperation?> signUserOperation({
    required UserOperation userOp,
    required AAChainConfig config,
    required SmartAccount account,
    required void Function() checkCurrent,
  }) async {
    if (_isSigning) return null;

    _isSigning = true;
    _lastError = null;
    notifyListeners();

    try {
      final credentialId = account.passkeyCredentialId;
      if (credentialId == null || credentialId.isEmpty) {
        throw PasskeyException('Smart account has no bound Passkey');
      }
      final credential = await _passkeyService.findCredential(credentialId);
      if (credential == null ||
          !_matchesCoordinate(
            account.passkeyPublicKeyX,
            credential.publicKeyX,
          ) ||
          !_matchesCoordinate(
            account.passkeyPublicKeyY,
            credential.publicKeyY,
          )) {
        throw PasskeyException(
          'Bound Passkey does not match the smart account',
        );
      }
      final userOpHash = UserOpHasher.hashPasskeyOperation(userOp, config);
      checkCurrent();
      final authResult = await _passkeyService.signUserOperation(
        userOpHash: userOpHash,
        credentialId: credentialId,
      );
      checkCurrent();
      final challenge = base64Url.encode(userOpHash).replaceAll('=', '');
      if (authResult.credentialId != credentialId ||
          authResult.challenge != challenge) {
        throw PasskeyException('Passkey assertion does not match the transfer');
      }

      // 3. Encode as on-chain verifiable signature
      final signature = PasskeySignatureBuilder.formatPasskeySignature(
        authResult,
      );

      // 4. Attach to UserOperation
      return SignatureBuilder.attachSignature(userOp, signature);
    } on PasskeyException catch (e) {
      if (!e.isCancelled) {
        _lastError = e.message;
      }
      return null;
    } catch (e) {
      _lastError = e.toString();
      return null;
    } finally {
      _isSigning = false;
      notifyListeners();
    }
  }

  static bool _matchesCoordinate(String? expected, String actual) {
    final hex = RegExp(r'^(?:0x)?([0-9a-f]{64})$', caseSensitive: false);
    final key = hex.firstMatch(expected ?? '')?.group(1);
    return key != null &&
        key.toLowerCase() == hex.firstMatch(actual)?.group(1)?.toLowerCase();
  }

  /// Get the primary Passkey credential for display purposes.
  Future<PasskeyCredential?> getPrimaryCredential() {
    return _passkeyService.getPrimaryCredential();
  }

  /// Check if Passkey signing is available.
  Future<bool> isAvailable() async {
    final supported = await PasskeyPlatformAdapter.isSupported();
    if (!supported) return false;
    return _passkeyService.isEnabled();
  }
}

/// Riverpod provider for PasskeySignerProvider.
final passkeySignerProvider = ChangeNotifierProvider<PasskeySignerProvider>((
  ref,
) {
  final secureStorage = SecureStorage();
  final passkeyService = PasskeyService(secureStorage);
  return PasskeySignerProvider(passkeyService);
});
