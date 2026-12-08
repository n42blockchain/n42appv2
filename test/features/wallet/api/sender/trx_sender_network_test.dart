import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/trx_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/trx_sender.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

class _Trx extends TrxApi {
  final reads = <String>[];
  int broadcasts = 0;

  @override
  Future<MessageModel> getBalanceTrx(
    String address,
    String contract, {
    bool isTest = false,
  }) async {
    expect(isTest, isTrue);
    reads.add(contract.isEmpty ? 'native' : 'token');
    return MessageModel()..data = BigInt.from(1000000000);
  }

  @override
  Future<MessageModel> getGasPriceTrx({bool isTest = false}) async {
    expect(isTest, isTrue);
    reads.add('gas');
    return MessageModel()..data = BigInt.one;
  }

  @override
  Future<MessageModel> getBlockNowTrx({bool isTest = false}) async {
    expect(isTest, isTrue);
    reads.add('block');
    return MessageModel()
      ..data = {
        'raw_data': {'timestamp': 123, 'number': 456},
      };
  }

  @override
  Future<MessageModel> sendTxTrx(String signStr, {bool isTest = false}) async {
    expect(isTest, isTrue);
    broadcasts++;
    return MessageModel()..data = 'a' * 64;
  }
}

class _Signer extends Trustdart {
  @override
  Future<String> signTransaction(
    String coin,
    String path,
    Map txData, {
    String mnemonic = '',
    String pk = '',
    String passphrase = '',
  }) async {
    expect(txData['cmd'], 'TRC20');
    expect(txData['blockTime'], 123);
    return '{"signature":["test-only"],"raw_data":{}}';
  }
}

void main() {
  setUpAll(() => S.load(const Locale('en')));

  test('TRC-20 send uses testnet for all reads and broadcasts once', () async {
    final api = _Trx();
    final sender = TrxSender(trxApi: api, trustdart: _Signer());
    final result = await sender.send(
      const SendParams(
        coinType: 'TRX',
        fromAddress: 'sender',
        toAddress: 'recipient',
        amount: 1,
        decimals: 6,
        tokenDecimals: 6,
        path: "m/44'/195'/0'/0/0",
        privateKey: 'fixture-only',
        isTest: true,
        contractAddress: 'contract',
      ),
    );
    expect(result.success, isTrue, reason: result.error);
    expect(result.txHash, 'a' * 64);
    expect(api.reads, ['native', 'token', 'gas', 'block']);
    expect(api.broadcasts, 1);
  });

  test(
    'unreadable TRON broadcast reply does not cause a second write',
    () async {
      final hash = 'a' * 64;
      final seen = <String>[];
      final api = TrxApi(
        broadcastRequest: (url, body, headers) async {
          seen.add(Uri.parse(url).path);
          expect(body['txID'], hash);
          return const HttpStatusResult(503, null);
        },
      );
      final result = await api.sendTxTrx('{"txID":"$hash"}', isTest: true);
      expect(result.error, isTrue);
      expect(result.data, 'TRON broadcast outcome is unknown');
      expect(seen, [endsWith('/v1/trx/test/wallet/broadcasttransaction')]);
    },
  );

  test(
    'TRON can recover the exact transaction ID from a duplicate reply',
    () async {
      final hash = 'a' * 64;
      final api = TrxApi(
        broadcastRequest: (_, _, _) async {
          return const HttpStatusResult(200, {
            'result': false,
            'code': 'DUP_TRANSACTION_ERROR',
          });
        },
      );
      final result = await api.sendTxTrx('{"txID":"$hash"}');
      expect(result.error, isFalse);
      expect(result.data, hash);
    },
  );
}
