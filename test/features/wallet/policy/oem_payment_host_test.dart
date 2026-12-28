import 'dart:async';

import 'package:sqflite/sqflite.dart' show Sqflite;

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet_oem_sdk/n42_wallet_oem_sdk.dart';
import 'package:n42_wallet/features/wallet/policy/restricted_signer.dart';
import 'package:n42_wallet/features/wallet/policy/oem_payment_host.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:web3dart/web3dart.dart' show keccak256, hexToBytes, bytesToHex;

void main() {
  sqfliteFfiInit();
  const account = '0x1111111111111111111111111111111111111111';
  const recipient = '0x2222222222222222222222222222222222222222';
  const asset = '0x3333333333333333333333333333333333333333';
  late Database db;
  late SigningPolicyAdmin admin;
  late OemPaymentHost host;
  var now = 1, signed = 0, sent = 0, reviews = 0;
  var active = true, timeout = false;
  var switchOnSend = false, failOnSend = false;
  Future<void> Function()? signingDelay;
  var chain = '0x5e';
  final block = '0x${'b' * 64}';
  final word = '1'.padLeft(64, '0');
  String topic(String address) => '0x${address.substring(2).padLeft(64, '0')}';
  var reviewers = <String>{'finance', 'director'};
  OemTransferRequest request(int n, {String amount = '1'}) =>
      OemTransferRequest(
        requestId: 'payment-$n',
        chainId: 94,
        asset: asset,
        recipient: recipient,
        amountBaseUnits: amount,
      );
  Future<OemTransferResult> pay(int n, {String amount = '1'}) => host.transfer(
    request(n, amount: amount),
    nonce: BigInt.from(n),
    gasLimit: BigInt.from(50000),
    gasPrice: BigInt.one,
  );
  OemPaymentHost open() => OemPaymentHost(
    database: db,
    config: OemWalletConfig(clientId: 'example', allowedChainIds: {94}),
    account: account,
    scope: 'payroll',
    now: () => now,
    requester: 'agent',
    approvers: {'finance', 'director', 'agent'},
    threshold: 2,
    isActive: () => active,
    testnet: false,
    requiredConfirmations: 12,
    rpcCall: (method, params) async => switch (method) {
      'eth_chainId' => chain,
      'eth_getTransactionByHash' => {
        'hash': params.first,
        'blockHash': block,
        'blockNumber': '0x10',
        'from': account,
        'to': asset,
        'value': '0x0',
        'input': '0xa9059cbb${topic(recipient).substring(2)}$word',
      },
      'eth_getTransactionReceipt' => {
        'transactionHash': params.first,
        'blockHash': block,
        'blockNumber': '0x10',
        'status': '0x1',
        'logs': [
          {
            'address': asset,
            'topics': [
              '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef',
              topic(account),
              topic(recipient),
            ],
            'data': '0x$word',
          },
        ],
      },
      'eth_getBlockByNumber' => {'hash': block},
      'eth_blockNumber' => '0x1b',
      _ => throw StateError('Unexpected RPC'),
    },
    review: (request, tx) async {
      reviews++;
      expect(tx.recipient, recipient);
      return reviewers;
    },
    sign: (tx) async {
      signed++;
      await signingDelay?.call();
      return '0x${tx.nonce.toRadixString(16).padLeft(8, '0')}';
    },
    broadcast: (raw) async {
      sent++;
      if (switchOnSend) active = false;
      if (failOnSend) {
        throw const OemWalletException(
          code: OemWalletErrorCode.rejected,
          message: 'internal provider detail',
        );
      }
      if (timeout) throw TimeoutException('no ack');
      return bytesToHex(keccak256(hexToBytes(raw)), include0x: true);
    },
  );
  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await OemPaymentHost.initialize(db);
    admin = SigningPolicyAdmin(db, delaySeconds: 10, now: () => now);
    await admin.install(
      'payroll',
      SigningPolicy(
        chainId: 94,
        account: account,
        asset: asset,
        recipients: {recipient},
        perTransfer: BigInt.two,
        perPeriod: BigInt.two,
        periodSeconds: 86400,
        expiresAt: 2000000000,
        maxFee: BigInt.from(100000),
      ),
    );
    signed = sent = reviews = 0;
    now = 1;
    active = true;
    signingDelay = null;
    switchOnSend = failOnSend = timeout = false;
    chain = '0x5e';
    reviewers = {'finance', 'director'};
    host = open();
  });
  tearDown(() => db.close());
  test(
    'freeze during signing stops broadcast and retains the reservation',
    () async {
      signingDelay = () => admin.freeze('payroll');
      await expectLater(pay(1), throwsA(isA<OemWalletException>()));
      expect([signed, sent], [1, 0]);
      expect(await db.query('signing_reservations'), hasLength(1));
    },
  );
  test('expiry during signing stops broadcast', () async {
    signingDelay = () async {
      now = 2000000000;
    };
    await expectLater(pay(1), throwsA(isA<OemWalletException>()));
    expect([signed, sent], [1, 0]);
  });
  test('withholds a late broadcast result after an account switch', () async {
    switchOnSend = true;
    await expectLater(pay(1), throwsA(isA<OemWalletException>()));
    active = true;
    expect(await host.reconcile(request(1)), isTrue);
    expect([sent, signed], [1, 1]);
  });
  test(
    'keeps provider details inside the host after broadcast fails',
    () async {
      failOnSend = true;
      await expectLater(
        pay(1),
        throwsA(
          isA<OemWalletException>().having(
            (e) => e.message,
            'message',
            'Payment requires reconciliation',
          ),
        ),
      );
    },
  );
  test(
    'distinct non-requesters, active account, limits and revocation',
    () async {
      for (final invalid in [
        {'agent', 'director'},
        {'finance', 'other'},
      ]) {
        reviewers = invalid;
        await expectLater(pay(1), throwsA(isA<OemWalletException>()));
      }
      reviewers = {'finance', 'director'};
      active = false;
      await expectLater(pay(1), throwsA(isA<OemWalletException>()));
      active = true;
      await pay(1, amount: '2');
      await expectLater(pay(2), throwsA(isA<OemWalletException>()));
      now += 86400;
      await admin.freeze('payroll');
      await expectLater(pay(3), throwsA(isA<OemWalletException>()));
      expect(signed, 1);
    },
  );
  test(
    'timeouts retain the hash, never retry signing or broadcasting',
    () async {
      timeout = true;
      await expectLater(pay(1), throwsA(isA<OemWalletException>()));
      host = open();
      await expectLater(pay(1), throwsA(isA<OemWalletException>()));
      expect([signed, sent], [1, 1]);
      chain = '0x1';
      expect(await host.reconcile(request(1)), isFalse);
      chain = '0x5e';
      expect(await host.reconcile(request(1, amount: '2')), isFalse);
      expect(await host.reconcile(request(1)), isTrue);
      expect((await pay(1)).status, OemTransferStatus.confirmed);
    },
  );
  test('concurrent duplicate requests produce one broadcast', () async {
    await Future.wait(
      List.generate(8, (_) async {
        try {
          await pay(1);
        } on OemWalletException catch (e) {
          expect(e.code, OemWalletErrorCode.duplicateRequest);
        }
      }),
    );
    expect([signed, sent], [1, 1]);
    await expectLater(pay(1, amount: '2'), throwsA(isA<OemWalletException>()));
  });
  test(
    '10000 synthetic payments retain exactly one confirmation each',
    () async {
      for (var i = 0; i < 10000; i++) {
        now += 86400;
        final result = await pay(i);
        expect(result.status, OemTransferStatus.submitted);
        expect(await host.reconcile(request(i)), isTrue);
        expect(await host.reconcile(request(i)), isTrue);
        expect((await pay(i)).status, OemTransferStatus.confirmed);
      }
      expect([signed, sent, reviews], [10000, 10000, 10000]);
      expect(
        Sqflite.firstIntValue(
          await db.rawQuery(
            "SELECT COUNT(*) FROM oem_payments WHERE status='confirmed'",
          ),
        ),
        10000,
      );
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
