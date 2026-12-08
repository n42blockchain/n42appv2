// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_btc.dart';

void main() {
  group('btcFeeDisplaySat', () {
    test('uses the rate-model estimate before an amount is entered', () {
      // calculateGasFee() leaves totalFees at 0 while price == 0.
      expect(btcFeeDisplaySat(0, 2500), 2500);
    });

    test('shows zero only when no estimate is available either', () {
      expect(btcFeeDisplaySat(0, 0), 0);
    });

    test('prefers the real computed fee once available', () {
      expect(btcFeeDisplaySat(4321, 2500), 4321);
    });
  });
}
