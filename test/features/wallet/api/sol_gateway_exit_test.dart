import 'package:fast_base58/fast_base58.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/sol_api.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/provider/transaction_state_resolver.dart';

Map<String, dynamic> account(Object? amount) => {
  'account': {
    'data': {
      'parsed': {
        'info': {
          'tokenAmount': {if (amount != null) 'amount': amount},
        },
      },
    },
  },
};

void main() {
  for (final (label, response, expected) in <(String, Map, BigInt?)>[
    (
      'service unavailable',
      {
        'error': {'message': 'unavailable'},
      },
      null,
    ),
    (
      'missing amount',
      {
        'result': {
          'value': [account(null)],
        },
      },
      null,
    ),
    (
      'negative amount',
      {
        'result': {
          'value': [account('-1')],
        },
      },
      null,
    ),
    (
      'fractional amount',
      {
        'result': {
          'value': [account('1.2')],
        },
      },
      null,
    ),
    (
      'confirmed zero',
      {
        'result': {'value': []},
      },
      BigInt.zero,
    ),
    (
      'exact integer across accounts',
      {
        'result': {
          'value': [account('9007199254740993'), account('7')],
        },
      },
      BigInt.parse('9007199254741000'),
    ),
  ]) {
    test('wallet Solana token balance: $label', () async {
      final api = TokenViewApi(
        solApi: SolApi(
          request: (url, body, {required enableRetry}) async {
            expect(url, 'https://api.testnet.solana.com');
            expect(body['method'], 'getTokenAccountsByOwner');
            expect(body['params'], [
              'owner',
              {'mint': 'mint'},
              {'encoding': 'jsonParsed'},
            ]);
            return response;
          },
        ),
      )..url = 'invalid://legacy/';
      final result = await api.getBalance(
        'Solana',
        'SOL',
        'owner',
        contract: 'mint',
        isTest: true,
      );
      expect(result?.error, expected == null);
      if (expected != null) expect(result?.data, expected);
    });
  }

  test('wallet Solana broadcast uses the selected RPC without retry', () async {
    final api = TokenViewApi(
      solApi: SolApi(
        request: (url, body, {required enableRetry}) async {
          expect(url, 'https://api.testnet.solana.com');
          expect(body['method'], 'sendTransaction');
          expect(body['params'], [
            'signed-message',
            {'encoding': 'base58'},
          ]);
          expect(enableRetry, isFalse);
          return {'result': 'signature'};
        },
      ),
    )..url = 'invalid://legacy/';
    final result = await api.sendTx(
      'Solana',
      'SOL',
      'signed-message',
      netMode: 'test',
    );
    expect(result?.error, isFalse);
    expect(result?.data, 'signature');
  });

  final signature = Base58Encode(List<int>.filled(64, 18));
  for (final (label, status, expected) in <(String, Object?, int)>[
    ('missing signature', null, 0),
    ('processed', {'confirmationStatus': 'processed', 'err': null}, 0),
    ('confirmed', {'confirmationStatus': 'confirmed', 'err': null}, 1),
    (
      'finalized failure',
      {'confirmationStatus': 'finalized', 'err': 'BlockhashNotFound'},
      2,
    ),
    ('malformed', {'confirmationStatus': 'finalized'}, -1),
  ]) {
    test('stored Solana transaction: $label', () async {
      final record = TransationRecordModel()
        ..coin = {'blockchainType': 'Solana', 'coinType': 'SOL'}
        ..isTest = 1
        ..txHash = signature;
      final resolver = TransactionStateResolver(
        solApi: SolApi(
          request: (url, body, {required enableRetry}) async {
            expect(url, 'https://api.testnet.solana.com');
            expect(body['method'], 'getSignatureStatuses');
            expect(body['params'], [
              [signature],
              {'searchTransactionHistory': true},
            ]);
            return {
              'result': {
                'value': [status],
              },
            };
          },
        ),
      );
      expect(await resolver.resolveState(record), expected);
    });
  }
}
