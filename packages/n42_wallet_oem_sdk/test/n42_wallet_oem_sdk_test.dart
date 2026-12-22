import 'package:n42_wallet_oem_sdk/n42_wallet_oem_sdk.dart';
import 'package:test/test.dart';

void main() {
  group('OEM wallet contract', () {
    final config = OemWalletConfig(
      clientId: 'oem.example',
      allowedChainIds: {94, 1},
    );

    test('does not expose private key fields', () {
      expect(OemWalletAccount(chainId: 94, address: '0xabc').address, '0xabc');
      expect(
        OemWalletCapability.values.map((capability) => capability.name),
        isNot(contains('privateKey')),
      );
    });

    test('validates explicit chain and base-unit amount', () {
      const request = OemTransferRequest(
        chainId: 94,
        asset: 'N',
        recipient: '0xrecipient',
        amountBaseUnits: '1000000000000000000',
      );
      expect(() => request.validate(config), returnsNormally);
    });

    test('rejects a chain outside the OEM allowlist', () {
      const request = OemTransferRequest(
        chainId: 5,
        asset: 'N',
        recipient: '0xrecipient',
        amountBaseUnits: '1',
      );
      expect(() => request.validate(config), throwsStateError);
    });

    test('rejects decimal or zero transfer amounts', () {
      for (final amount in ['1.5', '0', '-1', '']) {
        final request = OemTransferRequest(
          chainId: 94,
          asset: 'N',
          recipient: '0xrecipient',
          amountBaseUnits: amount,
        );
        expect(() => request.validate(config), throwsArgumentError);
      }
    });

    test('rejects oversized memo', () {
      final request = OemTransferRequest(
        chainId: 94,
        asset: 'N',
        recipient: '0xrecipient',
        amountBaseUnits: '1',
        memo: 'x' * 257,
      );
      expect(() => request.validate(config), throwsArgumentError);
    });
  });
}
