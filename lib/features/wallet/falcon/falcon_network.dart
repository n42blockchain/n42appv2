import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:web3dart/web3dart.dart' show bytesToHex, hexToBytes, keccak256;

import '../utils/transfer_serializer.dart';
import 'falcon_crypto.dart';
import 'falcon_transaction.dart';

final class FalconNetworkNotEnabled extends StateError {
  FalconNetworkNotEnabled()
    : super('This network has not enabled compatible Falcon-512 transactions');
}

final class FalconSubmissionPending extends StateError {
  FalconSubmissionPending() : super('Reconcile the previous submission first');
}

typedef FalconRpc = Future<Object?> Function(
  String method,
  List<Object?> params,
);

/// No fallback to ECDSA or to an unadvertised transaction encoding.
final class FalconNetwork {
  FalconNetwork(this.rpc, {FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();
  factory FalconNetwork.endpoint(String endpoint) {
    final uri = Uri.parse(endpoint);
    if (uri.userInfo.isNotEmpty ||
        uri.fragment.isNotEmpty ||
        uri.query.isNotEmpty ||
        !(uri.scheme == 'https' ||
            (uri.scheme == 'http' &&
                {'localhost', '127.0.0.1', '::1'}.contains(uri.host)))) {
      throw ArgumentError('Use HTTPS or a loopback test RPC');
    }
    final dio = Dio(
      BaseOptions(
        followRedirects: false,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
      ),
    );
    var nextId = 0;
    return FalconNetwork((method, params) async {
      final id = ++nextId;
      final response = await dio.post<Object?>(
        endpoint,
        data: {'jsonrpc': '2.0', 'id': id, 'method': method, 'params': params},
      );
      final data = response.data;
      final rpcError = data is Map ? data['error'] : null;
      if (method == 'n42_getPQCapabilities' &&
          data is Map &&
          data['jsonrpc'] == '2.0' &&
          data['id'] == id &&
          !data.containsKey('result') &&
          rpcError is Map &&
          rpcError['code'] == -32601) {
        throw FalconNetworkNotEnabled();
      }
      if (data is! Map ||
          data['jsonrpc'] != '2.0' ||
          data['id'] != id ||
          data.containsKey('error') ||
          !data.containsKey('result')) {
        throw StateError('RPC request failed');
      }
      return data['result'];
    });
  }
  final FalconRpc rpc;
  final FlutterSecureStorage _storage;
  static BigInt quantity(Object? value) {
    if (value is! String || !RegExp(r'^0x[0-9a-fA-F]{1,64}$').hasMatch(value)) {
      throw FormatException('Invalid RPC quantity');
    }
    return BigInt.parse(value.substring(2), radix: 16);
  }

  static String _slot(FalconTransaction tx) =>
      'n42.pq.pending.v1.${tx.chainId}.${tx.sender}';
  Future<Map<String, dynamic>?> pending(FalconTransaction tx) =>
      pendingAccount(tx.chainId, tx.sender);
  Future<Map<String, dynamic>?> pendingAccount(
    BigInt chainId,
    String sender,
  ) async {
    final raw = await _storage.read(key: 'n42.pq.pending.v1.$chainId.$sender');
    if (raw == null) return null;
    final value = jsonDecode(raw) as Map<String, dynamic>;
    if (value['chainId'] != '$chainId' ||
        value['sender'] != sender ||
        value['hash'] is! String ||
        !RegExp(r'^0x[0-9a-f]{64}$').hasMatch(value['hash'] as String)) {
      throw StateError('Pending submission record is invalid');
    }
    return value;
  }

  Future<void> checkSupport(BigInt chainId) async {
    final capabilities = await rpc('n42_getPQCapabilities', const []);
    if (capabilities is! Map ||
        capabilities['protocol'] != 'n42-pq-v1' ||
        capabilities['enabled'] != true ||
        capabilities['transactionType'] != '0x05' ||
        capabilities['algorithm'] != 'Falcon-512' ||
        capabilities['signatureEncoding'] != 'padded-666' ||
        capabilities['publicKeyMode'] != 0 ||
        quantity(capabilities['chainId']) != chainId ||
        quantity(await rpc('eth_chainId', const [])) != chainId) {
      throw FalconNetworkNotEnabled();
    }
  }

  Future<({BigInt nonce, BigInt tip, BigInt cap})> suggest(
    BigInt chainId,
    String sender,
  ) async {
    await checkSupport(chainId);
    final nonce = quantity(
      await rpc('eth_getTransactionCount', [sender, 'pending']),
    );
    final tip = quantity(await rpc('eth_maxPriorityFeePerGas', const []));
    final history = await rpc('eth_feeHistory', const ['0x1', 'latest', []]);
    final fees = history is Map ? history['baseFeePerGas'] : null;
    if (fees is! List || fees.length != 2) throw const FormatException();
    final cap = quantity(fees.last) * BigInt.two + tip;
    if (nonce.bitLength > 64 || cap.bitLength > 128 || cap == BigInt.zero) {
      throw const FormatException();
    }
    return (nonce: nonce, tip: tip, cap: cap);
  }

  Future<String> _broadcast(String raw, String hash) async {
    final returned = await rpc('eth_sendRawTransaction', [raw]);
    if (returned is! String || returned.toLowerCase() != hash) {
      throw StateError(
        'Submission outcome unknown; reconcile the original hash',
      );
    }
    return hash;
  }

  Future<bool> _spentAt(
    String sender,
    BigInt nonce,
    String height,
    String blockHash,
  ) async {
    final block = await rpc('eth_getBlockByNumber', [height, false]);
    return block is Map &&
        block['hash'] == blockHash &&
        quantity(block['number']) == quantity(height) &&
        quantity(await rpc('eth_getTransactionCount', [sender, height])) >
            nonce;
  }

  Future<String> _missing(
    BigInt chainId,
    String sender,
    Map<String, dynamic> record,
    Future<bool> Function(String, BigInt)? approveReplay,
    FalconNetwork? alternate,
    bool Function()? isOwnerCurrent,
  ) async {
    final hash = record['hash'] as String;
    if (await rpc('eth_getTransactionByHash', [hash]) != null) return 'pending';
    final nonce = BigInt.parse(record['nonce'] as String);
    final latest = quantity(
      await rpc('eth_getTransactionCount', [sender, 'latest']),
    );
    if (latest < nonce) return 'pending';
    if (latest == nonce) {
      final raw = record['raw'];
      if (raw == null || approveReplay == null) return 'pending';
      if (raw is! String ||
          raw.length > 8192 ||
          !RegExp(r'^0x05([0-9a-f]{2})+$').hasMatch(raw) ||
          bytesToHex(keccak256(hexToBytes(raw)), include0x: true) != hash) {
        throw const FormatException();
      }
      // Earlier wallets retained only the hash or the raw bytes.
      if (record['recipient'] is! String ||
          record['valueWei'] is! String ||
          record['gas'] is! String ||
          isOwnerCurrent == null ||
          !isOwnerCurrent()) {
        return 'pending';
      }
      Future<void> checkReplay() async {
        await checkSupport(chainId);
        final estimate = await estimateGas(
          sender,
          record['recipient'] as String,
          BigInt.parse(record['valueWei'] as String),
        );
        if (estimate > BigInt.parse(record['gas'] as String)) {
          throw StateError('Stored gas limit below current estimate');
        }
      }

      await checkReplay();
      if (!isOwnerCurrent() || !await approveReplay(hash, nonce)) {
        return 'pending';
      }
      // The confirmation sheet may stay open across a block or account change.
      if (!isOwnerCurrent() ||
          await rpc('eth_getTransactionReceipt', [hash]) != null ||
          await rpc('eth_getTransactionByHash', [hash]) != null ||
          quantity(await rpc('eth_getTransactionCount', [sender, 'pending'])) !=
              nonce) {
        return 'pending';
      }
      await checkReplay();
      if (!isOwnerCurrent()) return 'pending';
      await _broadcast(raw, hash);
      return 'rebroadcast';
    }
    // Require the nonce to have advanced at a common, 12-deep block.
    final depth = BigInt.from(11);
    final head = quantity(await rpc('eth_blockNumber', const []));
    if (head < depth) return 'pending';
    final height = '0x${(head - depth).toRadixString(16)}';
    final block = await rpc('eth_getBlockByNumber', [height, false]);
    if (block is! Map ||
        block['hash'] is! String ||
        !RegExp(r'^0x[0-9a-fA-F]{64}$').hasMatch(block['hash'] as String) ||
        quantity(block['number']) != head - depth ||
        quantity(await rpc('eth_getTransactionCount', [sender, height])) <=
            nonce) {
      return 'pending';
    }
    if (alternate == null || identical(this, alternate)) {
      return 'checkAlternate';
    }
    await alternate.checkSupport(chainId);
    if (quantity(await alternate.rpc('eth_blockNumber', const [])) < head ||
        !await alternate._spentAt(
          sender,
          nonce,
          height,
          block['hash'] as String,
        ) ||
        await alternate.rpc('eth_getTransactionReceipt', [hash]) != null ||
        await alternate.rpc('eth_getTransactionByHash', [hash]) != null ||
        await rpc('eth_getTransactionReceipt', [hash]) != null ||
        await rpc('eth_getTransactionByHash', [hash]) != null) {
      return 'pending';
    }
    await _storage.delete(key: 'n42.pq.pending.v1.$chainId.$sender');
    return 'nonceUsed';
  }

  /// Allow 2% variation between RPC backends only when filling the form.
  /// Validation and replay compare the signed limit to the unmodified estimate.
  Future<BigInt> suggestGas(
    String sender,
    String recipient,
    BigInt value,
  ) async {
    final estimate = await estimateGas(sender, recipient, value);
    final limit =
        (estimate * BigInt.from(102) + BigInt.from(99)) ~/ BigInt.from(100);
    if (limit.bitLength > 64) throw const FormatException();
    return limit;
  }

  Future<BigInt> estimateGas(
    String sender,
    String recipient,
    BigInt value,
  ) async {
    final gas = quantity(
      await rpc('eth_estimateGas', [
        {
          'from': sender,
          'to': recipient,
          'value': '0x${value.toRadixString(16)}',
          'data': '0x',
        },
      ]),
    );
    if (gas < BigInt.from(21000) || gas.bitLength > 64) {
      throw const FormatException();
    }
    return gas;
  }

  Future<void> validate(FalconTransaction tx) async {
    await checkSupport(tx.chainId);
    if (await pending(tx) != null) {
      throw FalconSubmissionPending();
    }
    final nonce = quantity(
      await rpc('eth_getTransactionCount', [tx.sender, 'pending']),
    );
    if (await estimateGas(tx.sender, tx.recipient, tx.value) > tx.gas) {
      throw StateError('Signed gas limit below current estimate');
    }
    final balance = quantity(
      await rpc('eth_getBalance', [tx.sender, 'pending']),
    );
    if (nonce != tx.nonce || balance < tx.value + tx.gas * tx.feeCap) {
      throw StateError('Nonce changed or balance is insufficient');
    }
  }

  /// The caller previews this immutable transaction and authenticates the owner
  /// before entering. A durable pending record precedes the sole broadcast.
  Future<String> submit(
    FalconTransaction tx,
    Uint8List signature,
    FalconCrypto crypto, {
    required bool Function() isOwnerCurrent,
  }) {
    // Snapshot before queueing or RPC awaits; verification and broadcast must
    // use the same bytes even if the caller reuses its buffer.
    final signedBytes = Uint8List.fromList(signature);
    return TransferSerializer.run('falcon:${tx.chainId}:${tx.sender}', () async {
      if (!crypto.verify(tx.publicKey, tx.digest, signedBytes)) {
        throw StateError('Invalid Falcon signature');
      }
      await validate(tx);
      if (!isOwnerCurrent()) {
        throw StateError('Wallet owner changed');
      }
      final raw = tx.encodeSigned(signedBytes);
      final hash = bytesToHex(keccak256(raw), include0x: true);
      final wire = bytesToHex(raw, include0x: true);
      await _storage.write(
        key: _slot(tx),
        value: jsonEncode({
          'chainId': '${tx.chainId}',
          'sender': tx.sender,
          'nonce': '${tx.nonce}',
          'hash': hash,
          'state': 'pending',
          'raw': wire,
          'gas': '${tx.gas}',
          'recipient': tx.recipient,
          'valueWei': '${tx.value}',
        }),
      );
      // Any error after this point keeps the pending record. A timeout, 5xx,
      // malformed response or RPC rejection is never an instruction to resend.
      if (!isOwnerCurrent()) {
        await _storage.delete(key: _slot(tx));
        throw StateError('Wallet owner changed before broadcast');
      }
      return _broadcast(wire, hash);
    });
  }

  Future<String> reconcile(FalconTransaction tx) =>
      reconcileAccount(tx.chainId, tx.sender);
  Future<String> reconcileAccount(
    BigInt chainId,
    String sender, {
    String? expectedHash,
    Future<bool> Function(String, BigInt)? approveReplay,
    FalconNetwork? alternate,
    bool Function()? isOwnerCurrent,
  }) => TransferSerializer.run('falcon:$chainId:$sender', () async {
    final record = await pendingAccount(chainId, sender);
    if (record == null) return 'none';
    if (expectedHash != null && record['hash'] != expectedHash) {
      throw FalconSubmissionPending();
    }
    if (quantity(await rpc('eth_chainId', const [])) != chainId) {
      throw StateError('Wrong reconciliation network');
    }
    final receipt = await rpc('eth_getTransactionReceipt', [record['hash']]);
    if (receipt == null) {
      return _missing(
        chainId,
        sender,
        record,
        approveReplay,
        alternate,
        isOwnerCurrent,
      );
    }
    if (receipt is! Map ||
        quantity(receipt['type']) != BigInt.from(5) ||
        receipt['transactionHash'] != record['hash'] ||
        receipt['blockHash'] is! String ||
        !RegExp(r'^0x[0-9a-fA-F]{64}$')
            .hasMatch(receipt['blockHash'] as String)) {
      throw StateError('Invalid transaction receipt');
    }
    final blockNumber = quantity(receipt['blockNumber']);
    final status = quantity(receipt['status']);
    if (status != BigInt.zero && status != BigInt.one) {
      throw StateError('Invalid receipt status');
    }
    final head = quantity(await rpc('eth_blockNumber', const []));
    final block = await rpc('eth_getBlockByNumber', [
      receipt['blockNumber'],
      false,
    ]);
    if (block is! Map ||
        block['hash'] != receipt['blockHash'] ||
        quantity(block['number']) != blockNumber ||
        block['transactions'] is! List ||
        !(block['transactions'] as List).contains(record['hash']) ||
        head < blockNumber + BigInt.from(11)) {
      return 'pending';
    }
    // Release only after a canonical receipt has twelve confirmations.
    await _storage.delete(key: 'n42.pq.pending.v1.$chainId.$sender');
    return status == BigInt.one ? 'confirmed' : 'failed';
  });
}
