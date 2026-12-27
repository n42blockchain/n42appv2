import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:n42_chat/n42_chat.dart'
    show WalletTransferReceiptRequest, WalletTransferReceiptState;
import 'package:n42_wallet_oem_sdk/n42_wallet_oem_sdk.dart';
import 'package:sqflite/sqflite.dart';
import 'package:web3dart/web3dart.dart' show bytesToHex, hexToBytes, keccak256;

import '../services/evm_transfer_receipt_verifier.dart';
import 'restricted_signer.dart';

/// Host only. The caller supplies a request, never identities, approvals,
/// signing credentials, chain receipts, nonce or fee estimates.
final class OemPaymentHost {
  OemPaymentHost({
    required Database database,
    required this.config,
    required this.account,
    required this.scope,
    required this.requester,
    required Set<String> approvers,
    required this.threshold,
    required this._now,
    required bool Function() isActive,
    required this._review,
    required this._sign,
    required this._broadcast,
    required this._rpcCall,
    required this.requiredConfirmations,
    required this.testnet,
  }) : _db = database,
       _active = isActive,
       _approvers = Set.unmodifiable(approvers.difference({requester})) {
    if (requiredConfirmations < 1 ||
        scope.trim().isEmpty ||
        requester.trim().isEmpty ||
        threshold < 1 ||
        threshold > _approvers.length ||
        _approvers.any((id) => id.trim().isEmpty)) {
      throw ArgumentError('Invalid payment approval policy');
    }
  }

  final EvmReceiptRpcCall _rpcCall;
  final int requiredConfirmations;
  final bool testnet;
  final Database _db;
  final OemWalletConfig config;
  final String account, scope, requester;
  final Set<String> _approvers;
  final int threshold;
  final int Function() _now;
  final bool Function() _active;
  final Future<Set<String>> Function(OemTransferRequest, RestrictedTransfer)
  _review;
  final Future<String> Function(RestrictedTransfer) _sign;
  final Future<String> Function(String) _broadcast;

  static Future<void> initialize(Database db) async {
    await RestrictedSigner.initialize(db);
    await db.execute(
      'CREATE TABLE IF NOT EXISTS oem_payments ('
      'scope TEXT NOT NULL, request TEXT NOT NULL, intent TEXT NOT NULL, '
      'hash TEXT NOT NULL, status TEXT NOT NULL, reviewers TEXT NOT NULL, '
      'created INTEGER NOT NULL, confirmed INTEGER, '
      'PRIMARY KEY(scope,request), UNIQUE(scope,hash))',
    );
  }

  String _intent(OemTransferRequest request) => sha256
      .convert(
        utf8.encode(
          jsonEncode([
            config.clientId,
            account.toLowerCase(),
            requester,
            request.toJson(),
          ]),
        ),
      )
      .toString();

  static const _duplicate = OemWalletException(
    code: OemWalletErrorCode.duplicateRequest,
    message: 'Reconcile the original payment',
  );
  static const _denied = OemWalletException(
    code: OemWalletErrorCode.rejected,
    message: 'Payment not authorized',
  );
  static const _unknown = OemWalletException(
    code: OemWalletErrorCode.providerUnavailable,
    message: 'Payment requires reconciliation',
  );

  Future<OemTransferResult> transfer(
    OemTransferRequest request, {
    required BigInt nonce,
    required BigInt gasLimit,
    required BigInt gasPrice,
  }) async {
    request.validateEvm(config);
    final id = request.requestId;
    final intent = _intent(request);
    try {
      if (!_active()) throw _denied;
      final prior = await _db.query(
        'oem_payments',
        where: 'scope=? AND request=?',
        whereArgs: [scope, id],
      );
      if (!_active()) throw _denied;
      if (prior.isNotEmpty) {
        final row = prior.single;
        if (row['intent'] != intent) throw _duplicate;
        if (row['status'] == 'pending') throw _unknown;
        return OemTransferResult(
          requestId: id,
          status: OemTransferStatus.values.byName(row['status'] as String),
          transactionHash: row['hash'] as String,
        );
      }
      final tx = RestrictedTransfer(
        chainId: request.chainId,
        account: account,
        recipient: request.recipient,
        asset: request.asset,
        units: BigInt.parse(request.amountBaseUnits),
        nonce: nonce,
        gasLimit: gasLimit,
        gasPrice: gasPrice,
      );
      late List<String> approved;
      late final String hash;
      final signer = RestrictedSigner(
        database: _db,
        scope: scope,
        now: _now,
        approve: (transfer) async {
          if (!_active()) return false;
          approved = (await _review(
            request,
            transfer,
          )).intersection(_approvers).toList()..sort();
          return approved.length >= threshold && _active();
        },
        sign: (transfer) async {
          if (!_active()) throw _denied;
          final raw = await _sign(transfer);
          if (!RegExp(r'^0x(?:[0-9a-fA-F]{2})+$').hasMatch(raw)) throw _unknown;
          hash = bytesToHex(keccak256(hexToBytes(raw)), include0x: true);
          // Persist before the network call so an ACK loss never triggers a second send.
          await _db.insert('oem_payments', {
            'scope': scope,
            'request': id,
            'intent': intent,
            'hash': hash,
            'status': 'pending',
            'reviewers': jsonEncode(approved),
            'created': _now(),
          });
          return raw;
        },
      );
      // The signer rechecks the policy after the hash is durable.
      final raw = await signer.sign(id, tx);
      if (!_active()) throw _denied;
      late final String acknowledged;
      try {
        acknowledged = await _broadcast(raw);
      } catch (_) {
        throw _unknown;
      }
      if (acknowledged.toLowerCase() != hash) throw _unknown;
      await _db.update(
        'oem_payments',
        {'status': 'submitted'},
        where: "scope=? AND request=? AND status='pending'",
        whereArgs: [scope, id],
      );
      if (!_active()) throw _denied;
      return OemTransferResult(
        requestId: id,
        status: OemTransferStatus.submitted,
        transactionHash: hash,
      );
    } on OemWalletException catch (error) {
      if (identical(error, _denied) ||
          identical(error, _duplicate) ||
          identical(error, _unknown)) {
        rethrow;
      }
      throw _unknown;
    } on StateError {
      final reserved = await _db.query(
        'signing_reservations',
        columns: ['at'],
        where: 'scope=? AND request=?',
        whereArgs: [scope, id],
      );
      throw reserved.isEmpty ? _denied : _duplicate;
    } on ArgumentError {
      throw _denied;
    } catch (_) {
      throw _unknown;
    }
  }

  /// Query the original hash even after a lost broadcast acknowledgment.
  /// The amount already uses base units, so no decimal scaling is needed.
  Future<bool> reconcile(OemTransferRequest request) async {
    request.validateEvm(config);
    final intent = _intent(request);
    final rows = await _db.query(
      'oem_payments',
      where: 'scope=? AND request=? AND intent=?',
      whereArgs: [scope, request.requestId, intent],
    );
    if (rows.length != 1 || !_active()) return false;
    final row = rows.single;
    if (row['status'] == 'confirmed') return true;
    final hash = row['hash'] as String;
    final native = request.asset == 'native';
    final result = await EvmTransferReceiptVerifier.verify(
      request: WalletTransferReceiptRequest(
        transactionHash: hash,
        senderAddress: account,
        receiverAddress: request.recipient,
        amount: request.amountBaseUnits,
        chain: 'eip155:${request.chainId}',
        network: testnet ? 'testnet' : 'mainnet',
        assetType: native ? 'native' : 'token',
        assetId: native ? null : request.asset,
      ),
      expectedChainId: request.chainId,
      requiredConfirmations: requiredConfirmations,
      decimals: 0,
      rpcCall: _rpcCall,
    );
    if (result.state != WalletTransferReceiptState.confirmed || !_active()) {
      return false;
    }
    final count = await _db.rawUpdate(
      "UPDATE oem_payments SET status='confirmed',confirmed=COALESCE(confirmed,?) "
      "WHERE scope=? AND request=? AND intent=? AND hash=?",
      [_now(), scope, request.requestId, intent, hash],
    );
    return count == 1 && _active();
  }
}
