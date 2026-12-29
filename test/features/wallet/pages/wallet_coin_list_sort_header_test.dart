// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_coin_list_header.dart';
import 'package:n42_wallet/features/wallet/provider/wallet_action_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

Widget _buildHeader(
  WalletActionProvider waValue, {
  required Color accent,
  required TextEditingController search,
  required FocusNode focus,
}) {
  return MaterialApp(
    localizationsDelegates: const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      S.delegate,
    ],
    supportedLocales: S.delegate.supportedLocales,
    theme: ThemeAdapter.buildLight(accent),
    home: Scaffold(
      body: ListenableBuilder(
        listenable: waValue,
        builder: (context, _) => CustomScrollView(
          slivers: [
            WalletCoinListHeader(
              waValue: waValue,
              smallAssetsThreshold: 0,
              onAddToken: () {},
              onChangeNetwork: () {},
              onThresholdChanged: (_) {},
              searchController: search,
              searchFocusNode: focus,
              isSearchVisible: false,
              onSearchVisibilityChanged: (_) {},
              onSearchChanged: (_) {},
              onRefresh: () {},
              onMarketTap: () {},
              onPortfolioTap: () {},
            ),
          ],
        ),
      ),
    ),
  );
}

List<SortArrowPainter> _painters(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .map((w) => w.painter)
    .whereType<SortArrowPainter>()
    .toList();

void main() {
  for (final accent in [ThemeAdapter.defaultAccent, const Color(0xFF34A853)]) {
    testWidgets('sort arrows highlight active direction with theme color '
        '(${accent.value.toRadixString(16)})', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final waValue = WalletActionProvider()
        ..walletInfoLsit.add(WalletInfo())
        ..walletIndex = 0;
      final search = TextEditingController();
      final focus = FocusNode();
      addTearDown(waValue.dispose);
      addTearDown(search.dispose);
      addTearDown(focus.dispose);

      await tester.pumpWidget(
        _buildHeader(waValue, accent: accent, search: search, focus: focus),
      );
      await tester.pumpAndSettle();

      final colors = AppColorTokens.of(
        tester.element(find.byType(CustomScrollView)),
      );
      final activeColor = colors.brandOnTint;
      expect(activeColor, isNot(colors.textSubtitle));
      final s = S.of(tester.element(find.byType(CustomScrollView)));

      // 首个排序维度为 Assets，默认降序（0）：下箭头高亮、上箭头压暗。
      expect(waValue.walletInfo.coinSort['assets'], 0);
      expect(_painters(tester).length, 2);
      var assetsPainter = _painters(tester).first;
      expect(assetsPainter.upColor, isNot(activeColor));
      expect(assetsPainter.downColor, activeColor);
      expect(
        find.byTooltip('${s.g_key_198} · ${s.g_wallet_sort_descending}'),
        findsOneWidget,
      );
      expect(find.byTooltip('24h% · ${s.g_wallet_sort_none}'), findsOneWidget);

      // 点击 Assets：降序（0）→ 未排序（-1），双箭头均压暗。
      await tester.tap(
        find.byTooltip('${s.g_key_198} · ${s.g_wallet_sort_descending}'),
      );
      await tester.pumpAndSettle();
      assetsPainter = _painters(tester).first;
      expect(waValue.walletInfo.coinSort['assets'], -1);
      expect(assetsPainter.upColor, isNot(activeColor));
      expect(assetsPainter.downColor, isNot(activeColor));
      expect(
        find.byTooltip('${s.g_key_198} · ${s.g_wallet_sort_none}'),
        findsOneWidget,
      );

      // 再点 Assets：未排序 → 升序（1），高亮切到上箭头。
      await tester.tap(
        find.byTooltip('${s.g_key_198} · ${s.g_wallet_sort_none}'),
      );
      await tester.pumpAndSettle();
      assetsPainter = _painters(tester).first;
      expect(waValue.walletInfo.coinSort['assets'], 1);
      expect(assetsPainter.upColor, activeColor);
      expect(assetsPainter.downColor, isNot(activeColor));
      expect(
        find.byTooltip('${s.g_key_198} · ${s.g_wallet_sort_ascending}'),
        findsOneWidget,
      );

      // 点击 24h%：未排序 → 降序（0），且 Assets 回到未排序。
      await tester.tap(find.byTooltip('24h% · ${s.g_wallet_sort_none}'));
      await tester.pumpAndSettle();
      expect(waValue.walletInfo.coinSort['change'], 0);
      expect(waValue.walletInfo.coinSort['assets'], -1);
      final changePainter = _painters(tester)[1];
      expect(changePainter.downColor, activeColor);
      expect(changePainter.upColor, isNot(activeColor));
      expect(
        find.byTooltip('24h% · ${s.g_wallet_sort_descending}'),
        findsOneWidget,
      );
      expect(
        find.byTooltip('${s.g_key_198} · ${s.g_wallet_sort_none}'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
