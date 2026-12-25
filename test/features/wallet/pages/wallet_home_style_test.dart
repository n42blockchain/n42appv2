// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_coin_item.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_coin_list_header.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_coin_list_section.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_page_top_bar.dart';
import 'package:n42_wallet/features/wallet/provider/wallet_action_provider.dart';
import 'package:n42_wallet/features/wallet/widgets/feature_entry_cards.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_board.dart';
import 'package:n42_wallet/features/wallet_connect/presentation/providers/wallet_connect_providers.dart';
import 'package:n42_wallet/features/wallet_connect/provider/wallet_connect_provider.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

import '../../../helpers/widget_test_helpers.dart';

CoinModel _styleSampleCoin({String symbol = 'ETH'}) => CoinModel()
  ..coin = {
    'coinType': 'ETH',
    'mKey': 'ETH',
    'miniName': symbol,
    'name': 'Ethereum',
    'blockchainType': 'Ethereum',
    'unit': symbol,
    'decimals': 18,
    'isContract': false,
  }
  ..balance = BigInt.parse('1250000000000000000')
  ..coinPrice = 2500
  ..value = 3125
  ..percentage = -1.24;

void main() {
  for (final theme in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('wallet home V3 style tokens in $theme', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final wap = WalletActionProvider()
        ..walletInfoLsit.add(WalletInfo())
        ..walletIndex = 0
        ..coinList = [_styleSampleCoin(), _styleSampleCoin(symbol: 'BTC')];
      final search = TextEditingController();
      final focus = FocusNode();
      final query = ValueNotifier('');
      addTearDown(wap.dispose);
      addTearDown(search.dispose);
      addTearDown(focus.dispose);
      addTearDown(query.dispose);

      await tester.pumpWidget(
        wrapForTest(
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: WalletBoard(
                  accountPrice: 0.004,
                  sendTap: () {},
                  receiveTap: () {},
                  swapTap: () {},
                ),
              ),
              SliverToBoxAdapter(
                child: FeatureEntryHorizontal(
                  onEnsTap: () {},
                  onSmartAccountTap: () {},
                ),
              ),
              WalletCoinListHeader(
                waValue: wap,
                smallAssetsThreshold: 0,
                onAddToken: () {},
                onChangeNetwork: () {},
                onThresholdChanged: (_) {},
                searchController: search,
                searchFocusNode: focus,
                isSearchVisible: true,
                onSearchVisibilityChanged: (_) {},
                onSearchChanged: (_) {},
                onRefresh: () {},
                onMarketTap: () {},
                onPortfolioTap: () {},
              ),
              WalletCoinListSliver(
                waValue: wap,
                smallAssetsThreshold: 0,
                searchQuery: query,
                discoveredTokens: const [],
                onDiscoveryDismiss: () {},
                onDiscoveryAdded: () {},
                onShowAllTap: () {},
                coinItemBuilder: (coin, key, group) => WalletCoinItem(
                  coinInfo: coin,
                  itemKey: key,
                  group: group,
                  transparentBackground: true,
                  showDivider: false,
                ),
              ),
            ],
          ),
          themeMode: theme,
        ),
      );
      await tester.pumpAndSettle();

      final c = AppColorTokens.of(tester.element(find.byType(WalletBoard)));

      // Hero action pills use translucent fill without an outline.
      final sendInk = tester.widget<Ink>(
        find.descendant(
          of: find.byKey(const ValueKey('wallet_action_send')),
          matching: find.byType(Ink),
        ),
      );
      expect((sendInk.decoration as BoxDecoration?)?.border, isNull);

      // ENS / Smart Wallet icon boxes follow the Me template (40x40, brand 20).
      final ensIcon = tester.widget<Icon>(
        find.byIcon(Icons.alternate_email_rounded),
      );
      expect(ensIcon.size, 20);
      expect(ensIcon.color, c.brand);
      final ensBoxFinder = find
          .ancestor(
            of: find.byIcon(Icons.alternate_email_rounded),
            matching: find.byType(Container),
          )
          .first;
      final ensBox = tester.getSize(ensBoxFinder);
      expect(ensBox.width, 40);
      expect(ensBox.height, 40);

      // Tokens toolbar icons and token search field are brand/outline-free.
      for (final icon in [
        Icons.search_rounded,
        Icons.add_rounded,
        Icons.more_horiz_rounded,
      ]) {
        final finder = find.byIcon(icon);
        expect(finder, findsOneWidget);
        expect(tester.widget<Icon>(finder).color, c.brand);
      }
      final searchField = tester.widget<TextField>(find.byType(TextField));
      final border = searchField.decoration!.border! as OutlineInputBorder;
      expect(border.borderSide, BorderSide.none);

      // Holdings render inside one V3 card with indented dividers.
      expect(
        find.ancestor(
          of: find.byType(WalletCoinItem).first,
          matching: find.byType(AppCard),
        ),
        findsOneWidget,
      );
      final surface = find.byKey(const ValueKey('wallet_coin_surface_c0'));
      expect(
        tester
            .widget<Material>(
              find
                  .descendant(of: surface, matching: find.byType(Material))
                  .first,
            )
            .color,
        Colors.transparent,
      );
      expect(tester.widget<Container>(surface).decoration, isNull);
      final rowPadding = tester.widget<Padding>(
        find.descendant(of: surface, matching: find.byType(Padding)).first,
      );
      expect(
        rowPadding.padding,
        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      );
      final expectedDividerColor = AppColorTokens.of(
        tester.element(find.byType(Divider).first),
      ).brandSubtle;
      expect(
        tester
            .widgetList<Divider>(find.byType(Divider))
            .any(
              (d) =>
                  d.indent == 56 &&
                  d.endIndent == 12 &&
                  d.color == expectedDividerColor,
            ),
        isTrue,
      );
      // 左列价格与涨跌幅保持单行，避免窄屏换行抬高行高。
      final rowFlex = tester
          .widgetList<Expanded>(
            find.descendant(of: surface, matching: find.byType(Expanded)),
          )
          .map((e) => e.flex)
          .toList();
      expect(rowFlex, contains(6));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('wallet top bar uses brand menu icon', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(
        WalletTopBar(
          walletName: 'Account2',
          isWatchOnly: false,
          onTitleTap: () {},
          onMenuTap: () {},
          onWalletConnectTap: () {},
          onScanTap: () {},
          onReceiveTap: () {},
          onAssistantTap: () {},
        ),
        overrides: [
          wcpBridgeProvider.overrideWith((ref) => WalletConnectProvider()),
        ],
      ),
    );
    await tester.pumpAndSettle();
    final c = AppColorTokens.of(tester.element(find.byType(WalletTopBar)));
    final menu = tester.widget<Icon>(find.byIcon(Icons.menu_rounded));
    expect(menu.color, c.brand);
    expect(menu.size, 22);
  });

  testWidgets('token list dividers follow style preset accent', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final wap = WalletActionProvider()
      ..walletInfoLsit.add(WalletInfo())
      ..walletIndex = 0
      ..coinList = [_styleSampleCoin(), _styleSampleCoin(symbol: 'BTC')];
    final query = ValueNotifier('');
    addTearDown(wap.dispose);
    addTearDown(query.dispose);

    Color? blueDivider;
    Color? emeraldDivider;
    for (final accent in {
      'blue': const Color(0xFF007AFF),
      'emerald': const Color(0xFF00A884),
    }.entries) {
      await tester.pumpWidget(
        wrapForTest(
          Theme(
            data: ThemeAdapter.buildLight(accent.value),
            child: CustomScrollView(
              slivers: [
                WalletCoinListSliver(
                  waValue: wap,
                  smallAssetsThreshold: 0,
                  searchQuery: query,
                  discoveredTokens: const [],
                  onDiscoveryDismiss: () {},
                  onDiscoveryAdded: () {},
                  onShowAllTap: () {},
                  coinItemBuilder: (coin, key, group) => WalletCoinItem(
                    coinInfo: coin,
                    itemKey: key,
                    group: group,
                    transparentBackground: true,
                    showDivider: false,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final divider = tester
          .widgetList<Divider>(find.byType(Divider))
          .firstWhere((d) => d.indent == 56 && d.endIndent == 12);
      final c = AppColorTokens.of(tester.element(find.byType(Divider).first));
      expect(divider.color, c.brandSubtle);
      if (accent.key == 'blue') {
        blueDivider = divider.color;
      } else {
        emeraldDivider = divider.color;
      }
    }
    expect(blueDivider, isNot(emeraldDivider));
    expect(tester.takeException(), isNull);
  });
}
