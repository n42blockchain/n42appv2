import 'package:n42_wallet_oem_sdk/n42_wallet_oem_sdk.dart';
import 'package:test/test.dart';

void main() {
  group('OEM wallet contract', () {
    final config = OemWalletConfig(
      clientId: 'oem.example',
      allowedChainIds: {94, 1},
    );

    test('does not expose private key fields', () {
      expect(
        const OemWalletAccount(chainId: 94, address: '0xabc').address,
        '0xabc',
      );
      expect(
        OemWalletCapability.values.map((capability) => capability.name),
        isNot(contains('privateKey')),
      );
    });

    test('validates explicit chain and base-unit amount', () {
      const request = OemTransferRequest(
        requestId: 'checkout-001',
        chainId: 94,
        asset: 'N',
        recipient: '0xrecipient',
        amountBaseUnits: '1000000000000000000',
      );
      expect(() => request.validate(config), returnsNormally);
    });

    test('rejects a chain outside the OEM allowlist', () {
      const request = OemTransferRequest(
        requestId: 'checkout-002',
        chainId: 5,
        asset: 'N',
        recipient: '0xrecipient',
        amountBaseUnits: '1',
      );
      expect(
        () => request.validate(config),
        throwsA(
          isA<OemWalletException>().having(
            (error) => error.code,
            'code',
            OemWalletErrorCode.unauthorizedChain,
          ),
        ),
      );
    });

    test('rejects decimal or zero transfer amounts', () {
      for (final entry in {
        '1.5': 'checkout-003',
        '0': 'checkout-004',
        '-1': 'checkout-005',
        '': 'checkout-006',
      }.entries) {
        final request = OemTransferRequest(
          requestId: entry.value,
          chainId: 94,
          asset: 'N',
          recipient: '0xrecipient',
          amountBaseUnits: entry.key,
        );
        expect(
          () => request.validate(config),
          throwsA(isA<OemWalletException>()),
        );
      }
    });

    test('rejects oversized memo', () {
      final request = OemTransferRequest(
        requestId: 'checkout-007',
        chainId: 94,
        asset: 'N',
        recipient: '0xrecipient',
        amountBaseUnits: '1',
        memo: 'x' * 257,
      );
      expect(
        () => request.validate(config),
        throwsA(isA<OemWalletException>()),
      );
    });

    test('rejects unsafe request IDs before a transfer can be retried', () {
      const request = OemTransferRequest(
        requestId: 'short',
        chainId: 94,
        asset: 'N',
        recipient: '0xrecipient',
        amountBaseUnits: '1',
      );
      expect(
        () => request.validate(config),
        throwsA(
          isA<OemWalletException>().having(
            (error) => error.code,
            'code',
            OemWalletErrorCode.invalidRequest,
          ),
        ),
      );
    });
  });
}
