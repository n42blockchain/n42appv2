import 'package:n42_wallet_oem_sdk/n42_wallet_oem_sdk.dart';
import 'package:test/test.dart';

void main() {
  final config = OemWalletConfig(
    clientId: 'n42.example',
    allowedChainIds: {94},
  );
  const wire = <String, dynamic>{
    'requestId': 'checkout-0001',
    'chainId': 94,
    'asset': '0x1111111111111111111111111111111111111111',
    'recipient': '0x2222222222222222222222222222222222222222',
    'amountBaseUnits': '9007199254740993',
    'memo': 'Invoice 42',
  };
  test('wire roundtrip preserves exact units', () {
    final request = OemTransferRequest.fromJson(wire, config);
    expect(request.toJson(), wire);
  });
  test('rejects malformed transfers before approval', () {
    for (final change in <Map<String, dynamic>>[
      {'privateKey': 'synthetic'},
      {'chainId': 94.5},
      {'chainId': 1},
      {'amountBaseUnits': 1.2},
      {'amountBaseUnits': '01'},
      {'amountBaseUnits': (BigInt.one << 256).toString()},
      {'asset': ' N'},
      {'memo': false},
      {'recipient': '0x0'},
      {'recipient': '0x0000000000000000000000000000000000000000'},
    ]) {
      expect(
        () => OemTransferRequest.fromJson({...wire, ...change}, config),
        throwsA(isA<OemWalletException>()),
      );
    }
  });
}
