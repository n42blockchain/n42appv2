import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/dot_fee_check.dart';

void main() {
  group('parsePartialFee', () {
    test('parses numeric and string partialFee', () {
      expect(
        parsePartialFee({'partialFee': '16666666'}),
        BigInt.from(16666666),
      );
      expect(parsePartialFee({'partialFee': 16666666}), BigInt.from(16666666));
    });

    test('returns null for malformed payloads', () {
      expect(parsePartialFee(null), isNull);
      expect(parsePartialFee('not a map'), isNull);
      expect(parsePartialFee({'partialFee': null}), isNull);
      expect(parsePartialFee({'partialFee': 'not-a-number'}), isNull);
      expect(parsePartialFee({'error': 'query failed'}), isNull);
    });
  });

  group('canBroadcastWithFee', () {
    final balance = BigInt.from(1000);
    final amount = BigInt.from(900);
    final estimate = BigInt.from(100);

    test('allows when real fee fits exactly', () {
      expect(
        canBroadcastWithFee(
          balance: balance,
          amount: amount,
          estimateFee: estimate,
          realFee: BigInt.from(100),
        ),
        isTrue,
      );
    });

    test('blocks when real fee is higher than the estimate', () {
      // Pre-sign estimate said 100 (900+100=1000, ok) but the real fee is 150.
      expect(
        canBroadcastWithFee(
          balance: balance,
          amount: amount,
          estimateFee: estimate,
          realFee: BigInt.from(150),
        ),
        isFalse,
      );
    });

    test('falls back to the estimate when the real fee lookup failed', () {
      expect(
        canBroadcastWithFee(
          balance: balance,
          amount: amount,
          estimateFee: estimate,
          realFee: null,
        ),
        isTrue,
      );
    });

    test(
      'still blocks on null real fee when the estimate itself overflows',
      () {
        expect(
          canBroadcastWithFee(
            balance: balance,
            amount: amount,
            estimateFee: BigInt.from(200),
            realFee: null,
          ),
          isFalse,
        );
      },
    );

    test('rejects a negative fee', () {
      expect(
        canBroadcastWithFee(
          balance: balance,
          amount: amount,
          estimateFee: estimate,
          realFee: BigInt.from(-1),
        ),
        isFalse,
      );
    });

    test('allows a lower real fee', () {
      expect(
        canBroadcastWithFee(
          balance: balance,
          amount: amount,
          estimateFee: estimate,
          realFee: BigInt.from(50),
        ),
        isTrue,
      );
    });
  });
}
