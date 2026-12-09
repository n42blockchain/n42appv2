import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/near_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/near_rpc_provider.dart';

void main() {
  setUp(() => NearRpcProvider.resetBreakerForTest());

  NearApi apiFor(dynamic Function(String url, Map body) respond) {
    final provider = NearRpcProvider(
      mainnetUrls: const ['https://rpc'],
      testnetUrls: const ['https://rpc-test'],
      enableBreaker: false,
      fetch: (url, {required method, data, header, timeout}) async {
        final body = data as Map<String, dynamic>;
        final out = respond(url, body);
        if (out is HttpStatusResult) return out;
        return HttpStatusResult(200, out);
      },
    );
    return NearApi(provider: provider);
  }

  Map<String, dynamic> unknownAccount() => {
    'error': {
      'name': 'HANDLER_ERROR',
      'cause': {
        'name': 'UNKNOWN_ACCOUNT',
        'info': {'requested_account_id': 'alice.near'},
      },
      'code': -32000,
      'message': 'Server error',
      'data': 'account alice.near does not exist while viewing',
    },
  };

  test('getBalance: UNKNOWN_ACCOUNT is zero, not an error', () async {
    final api = apiFor((url, body) => unknownAccount());
    final r = await api.getBalance('alice.near');
    expect(r.error, isFalse);
    expect(r.data, BigInt.zero);
  });

  test('getBalance: UNKNOWN_ACCOUNT via message text is zero', () async {
    final api = apiFor(
      (url, body) => {
        'error': {'message': 'account x.near does not exist while viewing'},
      },
    );
    final r = await api.getBalance('x.near');
    expect(r.error, isFalse);
    expect(r.data, BigInt.zero);
  });

  test('getBalance: a real funded account returns its amount', () async {
    final api = apiFor(
      (url, body) => {
        'result': {'amount': '5000000000000000000000000'},
      },
    );
    final r = await api.getBalance('alice.near');
    expect(r.error, isFalse);
    expect(r.data, BigInt.parse('5000000000000000000000000'));
  });

  test('missing account amount is an error', () async {
    final api = apiFor((url, body) => {'result': {}});
    expect((await api.getBalance('alice.near')).error, isTrue);
  });

  test('getBalance: other RPC errors stay errors', () async {
    final api = apiFor(
      (url, body) => {
        'error': {
          'name': 'HANDLER_ERROR',
          'cause': {'name': 'INTERNAL_ERROR'},
          'message': 'boom',
        },
      },
    );
    final r = await api.getBalance('alice.near');
    expect(r.error, isTrue);
  });

  test('getBalance: total transport failure stays an error', () async {
    final api = apiFor((url, body) => const HttpStatusResult(null, null));
    final r = await api.getBalance('alice.near');
    expect(r.error, isTrue);
  });

  test('getTransferBalance: UNKNOWN_ACCOUNT yields zero spendable', () async {
    final api = apiFor((url, body) => unknownAccount());
    final r = await api.getTransferBalance('alice.near');
    expect(r.error, isFalse);
    expect(r.data, {'balance': BigInt.zero, 'storageReserve': BigInt.zero});
  });

  test('getTransferBalance: funded account still computes reserve', () async {
    final api = apiFor((_, body) {
      if (body['method'] == 'query') {
        return {
          'result': {
            'amount': '100000',
            'locked': '0',
            'storage_usage': 1200,
            'block_hash': 'block',
          },
        };
      }
      return {
        'result': {
          'runtime_config': {'storage_amount_per_byte': '10'},
        },
      };
    });
    final r = await api.getTransferBalance('alice.near');
    expect(r.error, isFalse);
    expect(r.data, {
      'balance': BigInt.from(100000),
      'storageReserve': BigInt.from(12000),
    });
  });
}
