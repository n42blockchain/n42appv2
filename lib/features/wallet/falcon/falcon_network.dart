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

  Future<void> _requireReady(BigInt chainId, String sender) async {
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
    if (await pendingAccount(chainId, sender) != null) {
      throw FalconSubmissionPending();
    }
  }

  /// A transfer to an account that does not exist yet costs far more than
  /// 21,000 gas, and with too little the fee is lost and nothing is moved.
  Future<BigInt> _estimateGas(
    String sender,
    String recipient,
    BigInt value,
  ) async => quantity(
    await rpc('eth_estimateGas', [
      {
        'from': sender,
        'to': recipient,
        'value': '0x${value.toRadixString(16)}',
      },
    ]),
  );

  /// What the node proposes for the fields that the user left empty.
  Future<Map<String, BigInt>> suggest({
    required BigInt chainId,
    required String sender,
    required String recipient,
    required BigInt value,
  }) async {
    await _requireReady(chainId, sender);
    final nonce = quantity(
      await rpc('eth_getTransactionCount', [sender, 'pending']),
    );
    final tip = quantity(await rpc('eth_maxPriorityFeePerGas', const []));
    final block = await rpc('eth_getBlockByNumber', ['latest', false]);
    if (block is! Map) throw StateError('No latest block');
    final gas = await _estimateGas(sender, recipient, value);
    return {
      'nonce': nonce,
      'tipCap': tip,
      'feeCap': quantity(block['baseFeePerGas']) * BigInt.two + tip,
      // The same margin as for other EVM transfers.
      'gas': (gas * BigInt.from(6) + BigInt.from(4)) ~/ BigInt.from(5),
    };
  }

  Future<void> validate(FalconTransaction tx) async {
    await _requireReady(tx.chainId, tx.sender);
    final nonce = quantity(
      await rpc('eth_getTransactionCount', [tx.sender, 'pending']),
    );
    final balance = quantity(
      await rpc('eth_getBalance', [tx.sender, 'pending']),
    );
    if (nonce != tx.nonce || balance < tx.value + tx.gas * tx.feeCap) {
      throw StateError('Nonce changed or balance is insufficient');
    }
    if (await _estimateGas(tx.sender, tx.recipient, tx.value) > tx.gas) {
      throw StateError('Gas is below the estimate');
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
      await _storage.write(
        key: _slot(tx),
        value: jsonEncode({
          'chainId': '${tx.chainId}',
          'sender': tx.sender,
          'nonce': '${tx.nonce}',
          'hash': hash,
          'raw': bytesToHex(raw, include0x: true),
          'state': 'pending',
        }),
      );
      // Any error after this point keeps the pending record. A timeout, 5xx,
      // malformed response or RPC rejection is never an instruction to sign a
      // new transaction. Reconciliation may send these same bytes again.
      if (!isOwnerCurrent()) {
        await _storage.delete(key: _slot(tx));
        throw StateError('Wallet owner changed before broadcast');
      }
      final returned = await rpc('eth_sendRawTransaction', [
        bytesToHex(raw, include0x: true),
      ]);
      if (returned is! String || returned.toLowerCase() != hash) {
        throw StateError(
          'Submission outcome unknown; reconcile the original hash',
        );
      }
      return hash;
    });
  }

  Future<String> reconcile(FalconTransaction tx) =>
      reconcileAccount(tx.chainId, tx.sender);
  Future<String> reconcileAccount(BigInt chainId, String sender) =>
      TransferSerializer.run('falcon:$chainId:$sender', () async {
        final record = await pendingAccount(chainId, sender);
        if (record == null) return 'none';
        if (quantity(await rpc('eth_chainId', const [])) != chainId) {
          throw StateError('Wrong reconciliation network');
        }
        final receipt = await rpc('eth_getTransactionReceipt', [
          record['hash'],
        ]);
        if (receipt == null) return _reconcileMissing(chainId, sender, record);
        if (receipt is! Map ||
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

  /// No receipt: the node may still hold the transaction, may never have got
  /// it, or another transaction has used its nonce.
  Future<String> _reconcileMissing(
    BigInt chainId,
    String sender,
    Map<String, dynamic> record,
  ) async {
    if (await rpc('eth_getTransactionByHash', [record['hash']]) != null) {
      return 'pending';
    }
    final nonce = BigInt.parse(record['nonce'] as String);
    final settled =
        quantity(await rpc('eth_blockNumber', const [])) - BigInt.from(11);
    if (settled >= BigInt.zero &&
        quantity(
              await rpc('eth_getTransactionCount', [
                sender,
                '0x${settled.toRadixString(16)}',
              ]),
            ) >
            nonce) {
      // Used in a block with twelve confirmations, and not by this one.
      await _storage.delete(key: 'n42.pq.pending.v1.$chainId.$sender');
      return 'replaced';
    }
    final raw = record['raw'];
    if (raw is! String ||
        bytesToHex(keccak256(hexToBytes(raw)), include0x: true) !=
            record['hash'] ||
        quantity(await rpc('eth_getTransactionCount', [sender, 'latest'])) >
            nonce) {
      return 'pending';
    }
    // The same bytes have the same hash and nonce, so this can't pay twice.
    await rpc('eth_sendRawTransaction', [raw]);
    return 'resent';
  }
}
