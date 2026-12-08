import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ton_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/ton_sender.dart';
import 'package:n42_wallet/features/wallet/models/aggregated_token.dart';
import 'package:n42_wallet/features/wallet/utils/chain/ton_address.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

const _usdtRaw =
    '0:b113a994b5024a16719f69139328eb759596c38a25f59028b146fecdc3621dfe';

TonAddress _addr(int fill) =>
    TonAddress(0, Uint8List.fromList(List.filled(32, fill)));

final _me = _addr(0x11).friendly(bounceable: false);
final _to = _addr(0x22).friendly(bounceable: false);
final _myJettonWalletRaw = _addr(0x33).raw;

class _Api extends TonApi {
  BigInt tonBalance = BigInt.from(200000000); // 0.2 TON
  TonJettonWallet? wallet = TonJettonWallet(
    _myJettonWalletRaw,
    BigInt.from(5000000), // 5 USDT
  );
  bool recipientIsJettonWallet = false;
  String? submitted;

  @override
  Future<MessageModel> getBalanceTon(String address) async =>
      MessageModel()..data = tonBalance;

  @override
  Future<bool> isJettonWallet(String address) async => recipientIsJettonWallet;

  @override
  Future<TonJettonWallet?> getJettonWallet(String owner, String master) async {
    expect(owner, _me);
    expect(master, tonUsdtMaster);
    return wallet;
  }

  @override
  Future<MessageModel> getSeqnoTon(String address) async =>
      MessageModel()..data = 7;

  @override
  Future<MessageModel> submitTon(String signStr) async {
    submitted = signStr;
    return MessageModel()..data = 'request-id';
  }
}

class _Signer extends Trustdart {
  Map? payload;

  @override
  Future<String> signTransaction(
    String coin,
    String path,
    Map txData, {
    String mnemonic = '',
    String pk = '',
    String passphrase = '',
  }) async {
    payload = txData;
    return '{"boc":"te6ccBOC","hash":"${'ab' * 32}"}';
  }
}

SendParams _params({
  double amount = 1.5,
  String contract = tonUsdtMaster,
  bool sendMax = false,
  String to = '',
  String? memo = 'deposit-9',
}) => SendParams(
  coinType: 'TON',
  fromAddress: _me,
  toAddress: to.isEmpty ? _to : to,
  amount: amount,
  decimals: contract.isEmpty ? 9 : 6,
  path: "m/44'/607'/0'",
  sendMax: sendMax,
  isTest: false,
  contractAddress: contract,
  tokenDecimals: 0,
  memo: memo,
  privateKey: 'test-key',
  chainConfig: const {'unit': 'USDT'},
);

void main() {
  setUpAll(() async {
    await S.load(const Locale('en'));
  });

  group('TonAddress', () {
    test('USDT master: user-friendly and raw are the same account', () {
      final a = TonAddress.tryParse(tonUsdtMaster)!;
      expect(a.raw, _usdtRaw);
      expect(a.friendly(), tonUsdtMaster);
      expect(TonAddress.same(tonUsdtMaster, _usdtRaw.toUpperCase()), isTrue);
      // Same account, non-bounceable form.
      expect(TonAddress.same(a.friendly(bounceable: false), _usdtRaw), isTrue);
    });

    test('rejects a broken checksum and garbage', () {
      final bad = '${tonUsdtMaster.substring(0, 47)}A';
      expect(TonAddress.tryParse(bad), isNull);
      expect(TonAddress.tryParse('0:12'), isNull);
      expect(TonAddress.tryParse('hello'), isNull);
    });
  });

  test(
    'normalizeTonRecipient keeps raw addresses and unwraps ton:// links',
    () {
      expect(normalizeTonRecipient(' $_usdtRaw '), _usdtRaw);
      expect(normalizeTonRecipient('ton://transfer/$_to?amount=1'), _to);
      expect(normalizeTonRecipient('ton://transfer/%E0%A4%A'), isEmpty);
    },
  );

  group('parseJettonWallet', () {
    Map<String, dynamic> resp(String owner, String jetton) => {
      'jetton_wallets': [
        {
          'address': _myJettonWalletRaw.toUpperCase(),
          'balance': '1234',
          'owner': owner,
          'jetton': jetton,
        },
      ],
    };

    test('matches owner and master across encodings', () {
      final w = parseJettonWallet(
        resp(TonAddress.tryParse(_me)!.raw, _usdtRaw.toUpperCase()),
        owner: _me,
        master: tonUsdtMaster,
      );
      expect(w?.balance, BigInt.from(1234));
    });

    test('no jetton wallet yet is null (balance 0), not an error', () {
      expect(
        parseJettonWallet(
          {'jetton_wallets': []},
          owner: _me,
          master: tonUsdtMaster,
        ),
        isNull,
      );
    });

    test('a row for another owner or jetton is rejected', () {
      expect(
        () => parseJettonWallet(
          resp(TonAddress.tryParse(_to)!.raw, _usdtRaw),
          owner: _me,
          master: tonUsdtMaster,
        ),
        throwsFormatException,
      );
      expect(
        () => parseJettonWallet(
          resp(TonAddress.tryParse(_me)!.raw, _addr(9).raw),
          owner: _me,
          master: tonUsdtMaster,
        ),
        throwsFormatException,
      );
      expect(
        () => parseJettonWallet({'error': 'x'}, owner: _me, master: _me),
        throwsFormatException,
      );
    });
  });

  test('parseJettonInfo reads indexer metadata and content decimals', () {
    final info = parseJettonInfo({
      'jetton_masters': [
        {
          'address': _usdtRaw.toUpperCase(),
          'jetton_content': {'decimals': '6', 'uri': 'https://x'},
        },
      ],
      'metadata': {
        _usdtRaw: {
          'token_info': [
            {'type': 'jetton_masters', 'symbol': 'USD₮', 'name': 'Tether USD'},
          ],
        },
      },
    }, tonUsdtMaster);
    expect(info?.symbol, 'USD₮');
    expect(info?.name, 'Tether USD');
    expect(info?.decimals, 6);
    expect(parseJettonInfo({'jetton_masters': []}, tonUsdtMaster), isNull);
  });

  group('tonJettonTraceState (shape of a real USDT trace)', () {
    Map<String, dynamic> tx(String op, {bool aborted = false}) => {
      'in_msg': {'opcode': op},
      'description': {
        'aborted': aborted,
        'compute_ph': aborted ? null : {'success': true},
      },
    };
    Map<String, dynamic> trace(
      List<Map<String, dynamic>> txs, {
      bool incomplete = false,
    }) => {
      'traces': [
        {
          'is_incomplete': incomplete,
          'transactions': {for (var i = 0; i < txs.length; i++) 'h$i': txs[i]},
        },
      ],
    };

    test('delivered even though transfer_notification aborts', () {
      expect(
        tonJettonTraceState(
          trace([
            tx('0x7369676e'),
            tx('0x0f8a7ea5'),
            tx('0x178d4519'),
            tx('0x7362d09c', aborted: true),
            tx('0xd53276db'),
          ]),
        ),
        1,
      );
    });

    test('failed when a jetton wallet hop aborts', () {
      expect(tonJettonTraceState(trace([tx('0x0f8a7ea5', aborted: true)])), 2);
      expect(
        tonJettonTraceState(
          trace([tx('0x0f8a7ea5'), tx('0x178d4519', aborted: true)]),
        ),
        2,
      );
    });

    test('pending while incomplete or not indexed; failed if hop missing', () {
      expect(tonJettonTraceState({'traces': []}), 0);
      expect(
        tonJettonTraceState(trace([tx('0x0f8a7ea5')], incomplete: true)),
        0,
      );
      expect(tonJettonTraceState(trace([tx('0x7369676e')])), 2);
      expect(tonJettonTraceState({'error': 'x'}), -1);
    });
  });

  group('TonSender jetton transfer', () {
    late _Api api;
    late _Signer signer;
    late TonSender sender;
    setUp(() {
      api = _Api();
      signer = _Signer();
      sender = TonSender(apiFactory: (_) => api, trustdart: signer);
    });

    test(
      'signs transfer to the sender jetton wallet and records the hash',
      () async {
        final r = await sender.send(_params());
        expect(r.success, isTrue, reason: r.error);
        expect(r.txHash, 'ab' * 32);
        expect(api.submitted, 'te6ccBOC');
        final p = signer.payload!;
        expect(
          TonAddress.same(p['contractAddress'] as String, _myJettonWalletRaw),
          isTrue,
        );
        expect(p['contractAddress'], startsWith('EQ')); // bounceable
        expect(
          p['toAddress'],
          _to,
        ); // the recipient's wallet, not jetton wallet
        expect(p['fromAddress'], _me); // excess TON comes back here
        expect(p['amount'], BigInt.from(1500000).toRadixString(16));
        expect(p['attachedAmount'], tonJettonAttach.toRadixString(16));
        expect(p['forwardAmount'], '01');
        expect(p['memo'], 'deposit-9');
        expect(p['sequenceNumber'], 7);
        expect(p['withHash'], isTrue);
      },
    );

    test('send-max uses the whole jetton balance (fees are in TON)', () async {
      final r = await sender.send(_params(amount: 5, sendMax: true));
      expect(r.success, isTrue, reason: r.error);
      expect(signer.payload!['amount'], BigInt.from(5000000).toRadixString(16));
    });

    test('rejects a testnet-only recipient on mainnet', () async {
      final result = await sender.send(
        _params(to: _addr(0x22).friendly(testnet: true)),
      );
      expect(result.success, isFalse);
      expect(signer.payload, isNull);
      expect(api.submitted, isNull);
    });

    test(
      'rejects self transfers across equivalent address encodings',
      () async {
        final result = await sender.send(_params(to: _addr(0x11).raw));
        expect(result.success, isFalse);
        expect(signer.payload, isNull);
        expect(api.submitted, isNull);
      },
    );

    test('refuses a jetton wallet as recipient', () async {
      api.recipientIsJettonWallet = true;
      final r = await sender.send(_params());
      expect(r.success, isFalse);
      expect(signer.payload, isNull);
    });

    test('refuses without enough TON for fees', () async {
      api.tonBalance = tonJettonFeeNeeded - BigInt.one;
      final r = await sender.send(_params());
      expect(r.success, isFalse);
      expect(r.error, contains('TON'));
      expect(signer.payload, isNull);
    });

    test('refuses more than the jetton balance, or no jetton wallet', () async {
      expect((await sender.send(_params(amount: 6))).success, isFalse);
      api.wallet = null;
      expect((await sender.send(_params())).success, isFalse);
      expect(signer.payload, isNull);
    });

    test('native TON keeps the fee reserve on send-max', () async {
      api.tonBalance = BigInt.from(1000000000); // 1 TON
      final r = await sender.send(
        _params(contract: '', amount: 1, sendMax: true, memo: null),
      );
      expect(r.success, isTrue, reason: r.error);
      expect(
        signer.payload!['amount'],
        (BigInt.from(1000000000) - tonFeeReserve).toRadixString(16),
      );
      expect(signer.payload!['contractAddress'], '');
    });
  });
}
