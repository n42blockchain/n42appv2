import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:web3dart/web3dart.dart' show hexToBytes, keccak256, bytesToHex;
import 'package:n42_wallet/features/wallet/falcon/falcon_crypto.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_transaction.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_network.dart';

class _WriteFailStorage extends FlutterSecureStorage {
  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => throw StateError('injected durable write failure');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final path = Platform.environment['N42_PQ_LIBRARY'];
  if (path == null) {
    test('native network suite', () {}, skip: 'Set N42_PQ_LIBRARY');
    return;
  }
  final crypto = FalconCrypto(DynamicLibrary.open(path));
  final pair = crypto.generate();
  tearDownAll(() => pair.secretKey.fillRange(0, pair.secretKey.length, 0));
  final tx = FalconTransaction(
    chainId: BigInt.from(94),
    nonce: BigInt.zero,
    recipient: '0x2222222222222222222222222222222222222222',
    value: BigInt.one,
    gas: BigInt.from(21000),
    tipCap: BigInt.one,
    feeCap: BigInt.two,
    publicKey: pair.publicKey,
  );
  final sig = crypto.sign(pair.secretKey, tx.digest);
  late Map<String, Object?> caps;
  late int sends;
  late bool timeout, wrongHash, forked, owner, known;
  late String estimate, latestNonce, settledNonce;
  Object? receipt;
  var head = '0x20';
  late FalconNetwork network;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    caps = {
      'protocol': 'n42-pq-v1',
      'transactionType': '0x05',
      'algorithm': 'Falcon-512',
      'signatureEncoding': 'padded-666',
      'publicKeyMode': 0,
      'enabled': true,
      'chainId': '0x5e',
    };
    sends = 0;
    timeout = false;
    wrongHash = false;
    forked = false;
    owner = true;
    known = true;
    estimate = '0x5208';
    latestNonce = '0x0';
    settledNonce = '0x0';
    receipt = null;
    head = '0x20';
    network = FalconNetwork((method, params) async {
      switch (method) {
        case 'n42_getPQCapabilities':
          return caps;
        case 'eth_chainId':
          return '0x5e';
        case 'eth_getTransactionCount':
          return switch (params.last) {
            'pending' => '0x0',
            'latest' => latestNonce,
            _ => settledNonce,
          };
        case 'eth_estimateGas':
          return estimate;
        case 'eth_maxPriorityFeePerGas':
          return '0x3';
        case 'eth_getTransactionByHash':
          return known ? {'hash': params.single} : null;
        case 'eth_getBalance':
          return '0xffffffffffff';
        case 'eth_sendRawTransaction':
          sends++;
          if (timeout) throw TimeoutException('unknown');
          return wrongHash
              ? '0x${'00' * 32}'
              : bytesToHex(
                  keccak256(hexToBytes(params.single as String)),
                  include0x: true,
                );
        case 'eth_getTransactionReceipt':
          return receipt;
        case 'eth_blockNumber':
          return head;
        case 'eth_getBlockByNumber':
          return {
            'hash': '0x${(forked ? 'bb' : 'aa') * 32}',
            'number': params.first,
            'baseFeePerGas': '0x7',
            'transactions': [
              bytesToHex(keccak256(tx.encodeSigned(sig)), include0x: true),
            ],
          };
        default:
          throw StateError(method);
      }
    });
  });
  for (final mutateBeforeRpc in [false, true]) {
    test(
      'submission snapshots signature before RPC awaits: early=$mutateBeforeRpc',
      () async {
        final entered = Completer<void>();
        final resume = Completer<void>();
        final signature = Uint8List.fromList(sig);
        final expectedRaw = bytesToHex(
          tx.encodeSigned(signature),
          include0x: true,
        );
        String? submittedRaw;
        final delayed = FalconNetwork((method, params) async {
          if (method == 'n42_getPQCapabilities') {
            entered.complete();
            await resume.future;
          }
          if (method == 'eth_sendRawTransaction') {
            submittedRaw = params.single as String;
          }
          return network.rpc(method, params);
        });
        final submission = delayed.submit(
          tx,
          signature,
          crypto,
          isOwnerCurrent: () => true,
        );
        if (mutateBeforeRpc) signature.fillRange(0, signature.length, 0);
        await entered.future.timeout(const Duration(seconds: 3));
        if (!mutateBeforeRpc) signature.fillRange(0, signature.length, 0);
        resume.complete();
        final hash = await submission;
        expect(submittedRaw, expectedRaw);
        expect(
          hash,
          bytesToHex(keccak256(hexToBytes(expectedRaw)), include0x: true),
        );
        expect(sends, 1);
      },
    );
  }

  test('disabled, wrong algorithm, encoding, mode, chain and protocol reject before send', () async {
    for (final item in <String, Object?>{
      'enabled': false,
      'algorithm': 'ECDSA',
      'signatureEncoding': 'compressed',
      'publicKeyMode': 1,
      'chainId': '0x1',
      'protocol': 'unknown',
    }.entries) {
      final previous = caps[item.key];
      caps[item.key] = item.value;
      await expectLater(
        network.submit(tx, sig, crypto, isOwnerCurrent: () => true),
        throwsStateError,
      );
      caps[item.key] = previous;
    }
    expect(sends, 0);
  });
  test(
    'signed raw transaction is submitted once and same account stays locked',
    () async {
      final hash = await network.submit(
        tx,
        sig,
        crypto,
        isOwnerCurrent: () => true,
      );
      expect(hash, startsWith('0x'));
      expect(sends, 1);
      await expectLater(
        network.submit(tx, sig, crypto, isOwnerCurrent: () => true),
        throwsStateError,
      );
      expect(sends, 1);
      final pending = await network.pending(tx);
      expect(pending!['hash'], hash);
      expect(await network.reconcileAccount(tx.chainId, tx.sender), 'pending');
      expect(sends, 1);
    },
  );
  test(
    'timeout remains pending across network facade restart and never retries',
    () async {
      timeout = true;
      await expectLater(
        network.submit(tx, sig, crypto, isOwnerCurrent: () => true),
        throwsA(isA<TimeoutException>()),
      );
      final restarted = FalconNetwork(network.rpc);
      await expectLater(
        restarted.submit(tx, sig, crypto, isOwnerCurrent: () => true),
        throwsStateError,
      );
      expect(await restarted.reconcile(tx), 'pending');
      expect(sends, 1);
    },
  );
  test('hash mismatch remains pending', () async {
    wrongHash = true;
    await expectLater(
      network.submit(tx, sig, crypto, isOwnerCurrent: () => true),
      throwsStateError,
    );
    expect(await network.pending(tx), isNotNull);
    expect(sends, 1);
  });
  test('durable storage failure prevents broadcast', () async {
    final guarded = FalconNetwork(network.rpc, storage: _WriteFailStorage());
    await expectLater(
      guarded.submit(tx, sig, crypto, isOwnerCurrent: () => true),
      throwsStateError,
    );
    expect(sends, 0);
  });
  test(
    'owner loss after durable write removes only the unsent reservation',
    () async {
      var checks = 0;
      await expectLater(
        network.submit(tx, sig, crypto, isOwnerCurrent: () => ++checks == 1),
        throwsStateError,
      );
      expect(sends, 0);
      expect(await network.pending(tx), isNull);
    },
  );
  test('concurrent sends produce only one broadcast', () async {
    final results = await Future.wait(
      List.generate(5, (_) async {
        try {
          await network.submit(tx, sig, crypto, isOwnerCurrent: () => true);
          return true;
        } catch (_) {
          return false;
        }
      }),
    );
    expect(results.where((v) => v).length, 1);
    expect(sends, 1);
  });
  test('owner change rejects before any broadcast', () async {
    owner = false;
    await expectLater(
      network.submit(tx, sig, crypto, isOwnerCurrent: () => owner),
      throwsStateError,
    );
    expect(sends, 0);
    expect(await network.pending(tx), isNull);
  });
  test(
    'only canonical receipt with twelve confirmations releases pending state',
    () async {
      final hash = await network.submit(
        tx,
        sig,
        crypto,
        isOwnerCurrent: () => true,
      );
      receipt = {
        'transactionHash': hash,
        'blockHash': '0x${'aa' * 32}',
        'blockNumber': '0x10',
        'status': '0x1',
      };
      head = '0x11';
      expect(await network.reconcile(tx), 'pending');
      head = '0x20';
      forked = true;
      expect(await network.reconcile(tx), 'pending');
      forked = false;
      expect(await network.reconcile(tx), 'confirmed');
      expect(await network.pending(tx), isNull);
      expect(sends, 1);
    },
  );
  test(
    'inconsistent block evidence preserves pending and prevents resubmission',
    () async {
      final hash = await network.submit(
        tx,
        sig,
        crypto,
        isOwnerCurrent: () => true,
      );
      receipt = {
        'transactionHash': hash,
        'blockHash': '0x${'aa' * 32}',
        'blockNumber': '0x10',
        'status': '0x1',
      };
      for (final evidence in <Map<String, Object?>>[
        {
          'number': '0x11',
          'transactions': [hash],
        },
        {'number': '0x10', 'transactions': <String>[]},
        {
          'number': '0x10',
          'transactions': ['0x${'bb' * 32}'],
        },
        {'number': '0x10', 'transactions': null},
      ]) {
        final inconsistent = FalconNetwork((method, params) async {
          if (method == 'eth_getBlockByNumber') {
            return {'hash': '0x${'aa' * 32}', ...evidence};
          }
          return network.rpc(method, params);
        });
        expect(await inconsistent.reconcile(tx), 'pending');
        expect((await inconsistent.pending(tx))?['hash'], hash);
        await expectLater(
          inconsistent.submit(tx, sig, crypto, isOwnerCurrent: () => true),
          throwsA(isA<FalconSubmissionPending>()),
        );
        expect(sends, 1);
      }
      expect(await network.reconcile(tx), 'confirmed');
      expect(await network.pending(tx), isNull);
    },
  );
  test(
    'failed canonical receipt is a failure, not a successful payment',
    () async {
      final hash = await network.submit(
        tx,
        sig,
        crypto,
        isOwnerCurrent: () => true,
      );
      receipt = {
        'transactionHash': hash,
        'blockHash': '0x${'aa' * 32}',
        'blockNumber': '0x10',
        'status': '0x0',
      };
      expect(await network.reconcile(tx), 'failed');
      expect(sends, 1);
    },
  );
  test('empty fields are proposed by the node, gas with a margin', () async {
    estimate = '0x31f38';
    expect(
      await network.suggest(
        chainId: tx.chainId,
        sender: tx.sender,
        recipient: tx.recipient,
        value: tx.value,
      ),
      {
        'nonce': BigInt.zero,
        'tipCap': BigInt.from(3),
        'feeCap': BigInt.from(17),
        'gas': BigInt.from(245520),
      },
    );
  });
  test('gas below the estimate for a new account is never sent', () async {
    estimate = '0x31f38';
    await expectLater(
      network.submit(tx, sig, crypto, isOwnerCurrent: () => true),
      throwsStateError,
    );
    expect(sends, 0);
    expect(await network.pending(tx), isNull);
  });
  test('a lost transaction is sent again with the same bytes', () async {
    final raws = <Object?>[];
    final recording = FalconNetwork((method, params) {
      if (method == 'eth_sendRawTransaction') raws.add(params.single);
      return network.rpc(method, params);
    });
    timeout = true;
    await expectLater(
      recording.submit(tx, sig, crypto, isOwnerCurrent: () => true),
      throwsA(isA<TimeoutException>()),
    );
    known = false;
    await expectLater(
      recording.reconcile(tx),
      throwsA(isA<TimeoutException>()),
    );
    expect(await recording.pending(tx), isNotNull);
    timeout = false;
    expect(await recording.reconcile(tx), 'resent');
    expect(raws, hasLength(3));
    expect(raws.toSet(), hasLength(1));
    expect(await recording.pending(tx), isNotNull);
  });
  test('a used nonce releases the account only once it is settled', () async {
    await network.submit(tx, sig, crypto, isOwnerCurrent: () => true);
    known = false;
    latestNonce = '0x1';
    expect(await network.reconcile(tx), 'pending');
    expect(await network.pending(tx), isNotNull);
    settledNonce = '0x1';
    expect(await network.reconcile(tx), 'replaced');
    expect(await network.pending(tx), isNull);
    expect(sends, 1);
  });
  test('HTTPS policy rejects credentials, fragments, query secrets and remote HTTP', () {
    for (final url in [
      'http://example.com',
      'https://u:p@example.com',
      'https://example.com/#x',
      'https://example.com/?key=x',
    ]) {
      expect(() => FalconNetwork.endpoint(url), throwsArgumentError);
    }
    expect(FalconNetwork.endpoint('http://127.0.0.1:8545'), isNotNull);
  });
}
