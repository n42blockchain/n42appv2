import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/algo_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/algo_node_provider.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/provider/transaction_state_resolver.dart';

void main() {
  test('an Algorand receipt needs a confirmed round', () async {
    var round = 0;
    final api = AlgoApi(
      provider: AlgoNodeProvider(
        fetch: (url, {required method, data, header, timeout}) async {
          expect(url, contains('testnet-api.'));
          expect(url, endsWith('/v2/transactions/pending/TXID'));
          return HttpStatusResult(200, {
            'confirmed-round': round,
            'pool-error': '',
          });
        },
      ),
    );
    final resolver = TransactionStateResolver(algoApi: api);
    final record = TransationRecordModel()
      ..coin = {'blockchainType': 'Algorand', 'coinType': 'ALGO'}
      ..txHash = 'TXID'
      ..isTest = 1;

    expect(await resolver.resolveState(record), 0);
    round = 123;
    expect(await resolver.resolveState(record), 1);
  });
}
