import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ton_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xrp_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/cosmos_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/ton_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/vet_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/xrp_sender.dart';

void main() {
  test(
    'Cosmos rejects unsupported token and testnet signing before RPC',
    () async {
      for (final testnet in [true, false]) {
        final result = await CosmosSender().send(
          SendParams(
            coinType: 'ATOM',
            fromAddress: '',
            toAddress: '',
            amount: 1,
            decimals: 6,
            path: '',
            isTest: testnet,
            contractAddress: testnet ? '' : 'token',
          ),
        );
        expect(result.success, isFalse);
        expect(result.error, contains(testnet ? 'testnet' : 'token'));
      }
    },
  );

  test(
    'Cosmos review quotes use the native denom of the selected chain',
    () async {
      expect(await CosmosSender.quoteFee('ATOM', ''), BigInt.from(2000));
      expect(
        await CosmosSender.quoteFee('INJ', ''),
        BigInt.parse('100000000000000'),
      );
      expect(await CosmosSender.quoteFee('unknown', ''), isNull);
    },
  );

  group('cosmosFee', () {
    test('gas limit × floor price, rounded up', () {
      expect(
        cosmosFee(gasLimit: 200000, floorPrice: '0.01'),
        BigInt.from(2000),
      );
      expect(
        cosmosFee(gasLimit: 200000, floorPrice: '0.004'),
        BigInt.from(800),
      );
      expect(
        cosmosFee(gasLimit: 3, floorPrice: '0.5'),
        BigInt.from(2), // 1.5 → 2
      );
    });

    test('18-decimal denoms stay exact', () {
      expect(
        cosmosFee(gasLimit: 200000, floorPrice: '500000000'),
        BigInt.parse('100000000000000'),
      );
    });

    test('market price wins with 1.5× headroom when above the floor', () {
      expect(
        cosmosFee(gasLimit: 200000, floorPrice: '0.01', marketPrice: '0.03'),
        BigInt.from(9000),
      );
      expect(
        cosmosFee(gasLimit: 200000, floorPrice: '0.05', marketPrice: '0.005'),
        BigInt.from(10000),
      );
    });

    test('malformed prices count as zero', () {
      expect(
        cosmosFee(gasLimit: 200000, floorPrice: '0.01', marketPrice: 'abc'),
        BigInt.from(2000),
      );
    });
  });

  group('cosmosBaseAccount', () {
    test('BaseAccount', () {
      final a = cosmosBaseAccount({
        '@type': '/cosmos.auth.v1beta1.BaseAccount',
        'account_number': '42',
        'sequence': '7',
      });
      expect(a?.accountNumber, '42');
      expect(a?.sequence, '7');
    });

    test('Injective EthAccount', () {
      final a = cosmosBaseAccount({
        '@type': '/injective.types.v1beta1.EthAccount',
        'base_account': {'account_number': '9', 'sequence': '1'},
        'code_hash': 'xx',
      });
      expect(a?.accountNumber, '9');
      expect(a?.sequence, '1');
    });

    test('vesting account', () {
      final a = cosmosBaseAccount({
        'base_vesting_account': {
          'base_account': {'account_number': '5', 'sequence': '0'},
        },
      });
      expect(a?.accountNumber, '5');
    });

    test('missing account is null, not number 0', () {
      expect(cosmosBaseAccount(null), isNull);
      expect(cosmosBaseAccount({'foo': 1}), isNull);
    });
  });

  test('tonBounceable follows the address flag', () {
    expect(
      tonBounceable('UQBm--PFwDv1yCeS-QTJ-L8oiUpqo9IT1BwgVptlSq3ts4DV'),
      isFalse,
    );
    expect(
      tonBounceable('0QBm--PFwDv1yCeS-QTJ-L8oiUpqo9IT1BwgVptlSq3ts4DV'),
      isFalse,
    );
    expect(
      tonBounceable('EQBm--PFwDv1yCeS-QTJ-L8oiUpqo9IT1BwgVptlSq3ts90Q'),
      isTrue,
    );
    expect(
      tonBounceable(
        '0:66fbe3c5c03bf5c82792f904c9f8bf28894a6aa3d213d41c20569b654aaded',
      ),
      isTrue,
    );
  });

  test('vetBlockRef is the first 8 bytes of the block ID', () {
    expect(
      vetBlockRef('0x0134a6e5f1b2c3d4${'ab' * 24}'),
      BigInt.parse('0134a6e5f1b2c3d4', radix: 16),
    );
  });

  test('xrpFeeDrops reads drops, open-ledger fee with base floor', () {
    Map<String, dynamic> r(String base, String open) => {
      'drops': {'base_fee': base, 'minimum_fee': base, 'open_ledger_fee': open},
      'levels': {'minimum_level': '256'},
    };
    expect(XrpApi.xrpFeeDrops(r('10', '10')), BigInt.from(10));
    expect(XrpApi.xrpFeeDrops(r('10', '2500')), BigInt.from(2500));
    expect(XrpApi.xrpFeeDrops(r('12', '5')), BigInt.from(12));
  });

  test('xrpReserves reads drops from server_state', () {
    final r = xrpReserves({'reserve_base': 1000000, 'reserve_inc': 200000});
    expect(r?.base, BigInt.from(1000000));
    expect(r?.inc, BigInt.from(200000));
    expect(xrpReserves(null), isNull);
    expect(xrpReserves({'reserve_base': 'x'}), isNull);
  });

  test('parseTonSigned needs a BOC and a 32-byte hex hash', () {
    final h = 'ab' * 32;
    final r = parseTonSigned('{"boc":"te6cc","hash":"${h.toUpperCase()}"}');
    expect(r?.boc, 'te6cc');
    expect(r?.hash, h);
    expect(parseTonSigned('te6cc'), isNull); // plain BOC: no hash to record
    expect(parseTonSigned('{"boc":"te6cc","hash":"12"}'), isNull);
    expect(parseTonSigned(''), isNull);
  });

  group('tonTxState', () {
    Map<String, dynamic> tx(Map<String, dynamic> d) => {
      'transactions': [
        {'description': d},
      ],
    };
    test('not found yet', () {
      expect(tonTxState({'transactions': []}), 0);
    });
    test('success', () {
      expect(
        tonTxState(
          tx({
            'aborted': false,
            'compute_ph': {'success': true},
            'action': {'success': true, 'msgs_created': 1},
          }),
        ),
        1,
      );
    });
    test('aborted or failed phase', () {
      expect(tonTxState(tx({'aborted': true})), 2);
      expect(
        tonTxState(
          tx({
            'aborted': false,
            'compute_ph': {'success': false},
          }),
        ),
        2,
      );
      expect(
        tonTxState(
          tx({
            'aborted': false,
            'compute_ph': {'success': true},
            'action': {'success': false},
          }),
        ),
        2,
      );
    });
    test('incomplete state and skipped transfers cannot confirm a send', () {
      expect(tonTxState(tx({})), -1);
      expect(
        tonTxState({
          'transactions': [null],
        }),
        -1,
      );
      expect(
        tonTxState(
          tx({
            'aborted': false,
            'compute_ph': {'success': true},
            'action': {
              'success': true,
              'msgs_created': 0,
              'skipped_actions': 1,
            },
          }),
        ),
        2,
      );
    });
    test('malformed', () {
      expect(tonTxState({'error': 'x'}), -1);
      expect(tonTxState(null), -1);
    });
  });
}
