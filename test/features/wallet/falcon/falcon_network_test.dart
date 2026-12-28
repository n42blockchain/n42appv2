import 'dart:convert';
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
  late bool timeout, wrongHash, forked, owner;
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
    receipt = null;
    head = '0x20';
    network = FalconNetwork((method, params) async {
      switch (method) {
        case 'n42_getPQCapabilities':
          return caps;
        case 'eth_chainId':
          return '0x5e';
        case 'eth_getTransactionCount':
          return '0x0';
        case 'eth_estimateGas':
          return '0x5208';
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
        case 'eth_getTransactionByHash':
          return null;
        case 'eth_getTransactionReceipt':
          return receipt;
        case 'eth_blockNumber':
          return head;
        case 'eth_getBlockByNumber':
          return {
            'hash': '0x${(forked ? 'bb' : 'aa') * 32}',
            'number': params.first,
            'transactions': [
              bytesToHex(keccak256(tx.encodeSigned(sig)), include0x: true),
            ],
          };
        default:
          throw StateError(method);
      }
    });
  });
  test('v1 keeps the signed bytes before losing a response', () async {
    timeout = true;
    await expectLater(
      network.submit(tx, sig, crypto, isOwnerCurrent: () => true),
      throwsA(isA<TimeoutException>()),
    );
    expect(
      (await network.pending(tx))!['raw'],
      bytesToHex(tx.encodeSigned(sig), include0x: true),
    );
  });
  test('suggestions use pending nonce, tip and projected base fee', () async {
    final reader = FalconNetwork((method, params) async {
      if (method == 'eth_getTransactionCount') {
        expect(params, [tx.sender, 'pending']);
        return '0x9';
      }
      if (method == 'eth_maxPriorityFeePerGas') return '0x2';
      if (method == 'eth_feeHistory') {
        expect(params, ['0x1', 'latest', []]);
        return {
          'baseFeePerGas': ['0x7', '0x8'],
        };
      }
      return network.rpc(method, params);
    });
    final q = await reader.suggest(tx.chainId, tx.sender);
    expect(
      [q.nonce, q.tip, q.cap],
      [BigInt.from(9), BigInt.two, BigInt.from(18)],
    );
    caps['enabled'] = false;
    await expectLater(
      reader.suggest(tx.chainId, tx.sender),
      throwsA(isA<FalconNetworkNotEnabled>()),
    );
  });

  test(
    'unseen transfer needs consent and can only replay the stored bytes',
    () async {
      final hash = await network.submit(
        tx,
        sig,
        crypto,
        isOwnerCurrent: () => true,
      );
      final restarted = FalconNetwork((method, params) async {
        if (method == 'eth_sendRawTransaction') {
          expect(
            params.single,
            bytesToHex(tx.encodeSigned(sig), include0x: true),
          );
        }
        return network.rpc(method, params);
      });
      expect(
        await restarted.reconcileAccount(
          tx.chainId,
          tx.sender,
          isOwnerCurrent: () => owner,
          approveReplay: (_, _) async => false,
        ),
        'pending',
      );
      expect(sends, 1);
      expect(
        await restarted.reconcileAccount(
          tx.chainId,
          tx.sender,
          isOwnerCurrent: () => owner,
          approveReplay: (h, n) async => h == hash && n == tx.nonce,
        ),
        'rebroadcast',
      );
      expect(sends, 2);
      expect((await restarted.pending(tx))!['hash'], hash);
      caps['enabled'] = false;
      await expectLater(
        restarted.reconcileAccount(
          tx.chainId,
          tx.sender,
          isOwnerCurrent: () => owner,
          approveReplay: (_, _) async => true,
        ),
        throwsA(isA<FalconNetworkNotEnabled>()),
      );
      expect(sends, 2);
    },
  );

  test(
    'only two agreeing nodes at depth 12 resolve an occupied nonce',
    () async {
      final hash = await network.submit(
        tx,
        sig,
        crypto,
        isOwnerCurrent: () => true,
      );
      var found = true, deep = false;
      Future<Object?> lookup(String method, List<Object?> params) async {
        if (method == 'eth_getTransactionByHash') {
          return found ? {'hash': hash} : null;
        }
        if (method == 'eth_getTransactionCount') {
          return params.last == 'latest' || deep ? '0x1' : '0x0';
        }
        if (method == 'eth_getBlockByNumber') {
          return {'number': params.first, 'hash': '0x${'77' * 32}'};
        }
        return network.rpc(method, params);
      }

      final first = FalconNetwork(lookup);
      final second = FalconNetwork(lookup);
      Future<String> check() => first.reconcileAccount(
        tx.chainId,
        tx.sender,
        alternate: second,
        isOwnerCurrent: () => owner,
        approveReplay: (_, _) async => fail('never replay'),
      );
      expect(await check(), 'pending');
      found = false;
      expect(await check(), 'pending');
      deep = true;
      expect(
        await first.reconcileAccount(tx.chainId, tx.sender),
        'checkAlternate',
      );
      final other = FalconNetwork(
        (m, p) async => m == 'eth_getBlockByNumber'
            ? {'number': p.first, 'hash': '0x${'88' * 32}'}
            : await lookup(m, p),
      );
      expect(
        await first.reconcileAccount(tx.chainId, tx.sender, alternate: other),
        'pending',
      );
      expect(await first.pending(tx), isNotNull);
      expect(await check(), 'nonceUsed');
      expect(await first.pending(tx), isNull);
      expect(sends, 1);
    },
  );
  test('legacy records and altered wire data cannot trigger a send', () async {
    final hash = await network.submit(
      tx,
      sig,
      crypto,
      isOwnerCurrent: () => true,
    );
    final record = (await network.pending(tx))!..remove('raw');
    Future<String> check() => network.reconcileAccount(
      tx.chainId,
      tx.sender,
      isOwnerCurrent: () => owner,
      approveReplay: (_, _) async => fail('unsafe replay'),
    );
    Future<void> save() => const FlutterSecureStorage().write(
      key: 'n42.pq.pending.v1.${tx.chainId}.${tx.sender}',
      value: jsonEncode(record),
    );
    await save();
    expect(await check(), 'pending');
    record['raw'] = '0x0500';
    await save();
    await expectLater(check(), throwsFormatException);
    expect((await network.pending(tx))!['hash'], hash);
    expect(sends, 1);
  });
  test('wrong receipt type never clears the original hash', () async {
    final hash = await network.submit(
      tx,
      sig,
      crypto,
      isOwnerCurrent: () => true,
    );
    receipt = {
      'type': '0x2',
      'transactionHash': hash,
      'blockHash': '0x${'aa' * 32}',
      'blockNumber': '0x10',
      'status': '0x1',
    };
    await expectLater(network.reconcile(tx), throwsStateError);
    expect((await network.pending(tx))!['hash'], hash);
  });
  test(
    'a new address requiring more gas blocks the original signature',
    () async {
      var estimates = 0;
      final n = FalconNetwork((method, params) async {
        if (method == 'eth_estimateGas') {
          estimates++;
          expect(params, [
            {
              'from': tx.sender,
              'to': tx.recipient,
              'value': '0x1',
              'data': '0x',
            },
          ]);
          return estimates == 1 ? '0x5208' : '0x31f38';
        }
        return network.rpc(method, params);
      });
      await n.validate(tx);
      await expectLater(
        n.submit(tx, sig, crypto, isOwnerCurrent: () => true),
        throwsStateError,
      );
      expect(estimates, 2);
      expect(sends, 0);
      expect(await n.pending(tx), isNull);
    },
  );
  test('automatic gas adds two percent rounded up within uint64', () async {
    var estimate = '0x5208';
    final n = FalconNetwork((method, params) async => estimate);
    Future<BigInt> fill() => n.suggestGas(tx.sender, tx.recipient, tx.value);
    expect(await fill(), BigInt.from(21420));
    estimate = '0x5209';
    expect(await fill(), BigInt.from(21422));
    estimate = '0xffffffffffffffff';
    await expectLater(fill(), throwsFormatException);
  });

  test('new-account estimate is usable and rising gas blocks replay', () async {
    var estimate = '0x31f38';
    final n = FalconNetwork((method, params) async {
      if (method == 'eth_estimateGas') return estimate;
      return network.rpc(method, params);
    });
    final gas = await n.suggestGas(tx.sender, tx.recipient, tx.value);
    expect(gas, BigInt.from(208692));
    // A different upstream may return a higher estimate during validation.
    estimate = '0x${gas.toRadixString(16)}';
    final fresh = FalconTransaction(
      chainId: tx.chainId,
      nonce: tx.nonce,
      recipient: tx.recipient,
      value: tx.value,
      gas: gas,
      tipCap: tx.tipCap,
      feeCap: tx.feeCap,
      publicKey: tx.publicKey,
    );
    final hash = await n.submit(
      fresh,
      crypto.sign(pair.secretKey, fresh.digest),
      crypto,
      isOwnerCurrent: () => true,
    );
    estimate = '0x${(gas + BigInt.one).toRadixString(16)}';
    await expectLater(
      n.reconcileAccount(
        tx.chainId,
        tx.sender,
        isOwnerCurrent: () => owner,
        approveReplay: (_, _) async =>
            fail('must not replay with insufficient gas'),
      ),
      throwsStateError,
    );
    expect((await n.pending(tx))!['hash'], hash);
    expect(sends, 1);
  });

  for (final change in [
    'gas',
    'mined',
    'nonce',
    'disabled',
    'legacy',
    'owner',
  ]) {
    test('pending replay rechecks $change before broadcast', () async {
      final hash = await network.submit(
        tx,
        sig,
        crypto,
        isOwnerCurrent: () => true,
      );
      if (change == 'legacy') {
        final record = (await network.pending(tx))!
          ..remove('gas')
          ..remove('recipient')
          ..remove('valueWei');
        await const FlutterSecureStorage().write(
          key: 'n42.pq.pending.v1.${tx.chainId}.${tx.sender}',
          value: jsonEncode(record),
        );
      }
      var approved = false;
      final resumed = FalconNetwork((method, params) async {
        if (approved) {
          if (change == 'owner' && method == 'eth_estimateGas') owner = false;
          if (change == 'gas' && method == 'eth_estimateGas') return '0x31f38';
          if (change == 'mined' && method == 'eth_getTransactionReceipt') {
            return {'transactionHash': hash};
          }
          if (change == 'nonce' && method == 'eth_getTransactionCount') {
            return '0x1';
          }
        }
        return network.rpc(method, params);
      });
      final result = resumed.reconcileAccount(
        tx.chainId,
        tx.sender,
        isOwnerCurrent: () => owner,
        approveReplay: (_, _) async {
          approved = true;
          if (change == 'disabled') caps['enabled'] = false;
          return true;
        },
      );
      if (change == 'gas' || change == 'disabled') {
        await expectLater(result, throwsStateError);
      } else {
        expect(await result, 'pending');
      }
      expect(approved, change != 'legacy');
      expect(sends, 1);
      expect((await resumed.pending(tx))!['hash'], hash);
    });
  }
  test('imported query cannot reconcile another signed transfer', () async {
    await network.submit(tx, sig, crypto, isOwnerCurrent: () => true);
    await expectLater(
      network.reconcileAccount(
        tx.chainId,
        tx.sender,
        expectedHash: '0x${'00' * 32}',
      ),
      throwsA(isA<FalconSubmissionPending>()),
    );
    expect(await network.pending(tx), isNotNull);
    expect(sends, 1);
  });

  test('capability check discloses no sender and never submits', () async {
    final calls = <String>[];
    final reader = FalconNetwork((method, params) async {
      calls.add(method);
      expect(params, isEmpty);
      return method == 'n42_getPQCapabilities' ? caps : '0x5e';
    });
    await reader.checkSupport(BigInt.from(94));
    expect(calls, ['n42_getPQCapabilities', 'eth_chainId']);
    caps['enabled'] = false;
    await expectLater(
      reader.checkSupport(BigInt.from(94)),
      throwsA(isA<FalconNetworkNotEnabled>()),
    );
    expect(sends, 0);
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
        'type': '0x5',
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
        'type': '0x5',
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
        'type': '0x5',
        'transactionHash': hash,
        'blockHash': '0x${'aa' * 32}',
        'blockNumber': '0x10',
        'status': '0x0',
      };
      expect(await network.reconcile(tx), 'failed');
      expect(sends, 1);
    },
  );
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
