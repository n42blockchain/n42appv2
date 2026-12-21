import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/wallet/api/dex_swap_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_limit_order_form.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_form_widgets.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_home.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_token_card.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';

import '../../../../helpers/widget_test_helpers.dart';
import '../../../../helpers/test_current_user.dart';

const _owner = '0x0000000000000000000000000000000000000011';

void main() {
  testWidgets('chain chips render as a single horizontal row', (tester) async {
    await tester.pumpWidget(
      wrapForTest(
        Directionality(
          textDirection: TextDirection.ltr,
          child: SizedBox(
            width: 320,
            child: DexChainChips(selectedChain: 'ETH', onChainChanged: (_) {}),
          ),
        ),
      ),
    );
    await tester.pump();

    // Single scrollable row, not a Wrap that drops BASE onto a second line.
    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(AppFilterChip), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'exchange card keeps two token cards embedded and a segmented mode',
    (tester) async {
      final wap = WalletActionProvider()..walletIndex = 0;
      final coin = CoinModel()
        ..address = _owner
        ..coin = {
          'coinType': 'ETH',
          'blockchainType': 'Ethereum',
          'contract': '',
          'unit': 'ETH',
          'decimals': 18,
          'path': {'legacy': "m/44'/60'/0'/0/0"},
        };
      wap.walletInfoList.add(WalletInfo()..timestamp = 'wallet');
      wap.coinModels.add(coin);

      await tester.pumpWidget(
        wrapForTest(
          DexSwapHome(
            api: DexSwapApi(),
            senderForChain: (_) => throw UnimplementedError(),
          ),
          overrides: [
            wapBridgeProvider.overrideWith((ref) => wap),
            currentUserProvider.overrideWith((ref) => TestCurrentUser()),
          ],
        ),
      );
      await tester.pumpAndSettle();

      final cards = tester.widgetList<DexTokenCard>(find.byType(DexTokenCard));
      expect(cards.length, 2, reason: 'pay + get cards stay separate widgets');
      expect(cards.every((c) => c.embedded), isTrue);
      // Market / Limit is one segmented control. Its segments must use
      // `padded` tap targets: `shrinkWrap` plus the fixed outer height used to
      // draw a border taller than the segment background (grey strip below).
      final modeSegmented = tester.widget<SegmentedButton<bool>>(
        find.byType(SegmentedButton<bool>),
      );
      expect(modeSegmented.style?.tapTargetSize, MaterialTapTargetSize.padded);
      // The long spending address is shortened, not shown in full.
      expect(find.textContaining(_owner), findsNothing);
      expect(find.textContaining('0x0000…0011'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('limit tab uses a combined card and a pinned submit bar', (
    tester,
  ) async {
    final wap = WalletActionProvider()..walletIndex = 0;
    final coin = CoinModel()
      ..address = _owner
      ..coin = {
        'coinType': 'ETH',
        'blockchainType': 'Ethereum',
        'contract': '',
        'unit': 'ETH',
        'decimals': 18,
        'path': {'legacy': "m/44'/60'/0'/0/0"},
      };
    wap.walletInfoList.add(WalletInfo()..timestamp = 'wallet');
    wap.coinModels.add(coin);

    await tester.pumpWidget(
      wrapForTest(
        DexSwapHome(
          api: DexSwapApi(),
          senderForChain: (_) => throw UnimplementedError(),
        ),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => wap),
          currentUserProvider.overrideWith((ref) => TestCurrentUser()),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Limit'));
    await tester.pumpAndSettle();

    expect(find.byType(DexLimitOrderForm), findsOneWidget);
    // Pay + get are embedded in a single card, just like market mode.
    final cards = tester.widgetList<DexTokenCard>(find.byType(DexTokenCard));
    expect(cards.length, 2);
    expect(cards.every((c) => c.embedded), isTrue);
    // No `USDT/?` placeholder before tokens are selected.
    expect(find.text('Limit Price'), findsOneWidget);
    expect(find.textContaining('?'), findsNothing);
    expect(find.text('Place Limit Order'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
