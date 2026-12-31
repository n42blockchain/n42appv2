// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:n42_chat/l10n/app_localizations.dart';
import 'package:n42_chat/src/presentation/pages/discover/discover_page.dart';
import 'package:n42_chat/src/presentation/pages/profile/services_page.dart';
import 'package:n42_wallet/features/live/domain/live_beauty_settings.dart';
import 'package:n42_wallet/features/live/presentation/widgets/live_beauty_sheet.dart';
import 'package:n42_wallet/generated/l10n.dart' as wallet;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('captures Discover, Me services, and live beauty on device', (
    tester,
  ) async {
    await tester.pumpWidget(_chatApp(const DiscoverPage()));
    await tester.pumpAndSettle();
    final chat = S.of(tester.element(find.byType(DiscoverPage)))!;
    expect(find.text(chat.discoverListen), findsOneWidget);
    expect(find.text(chat.discoverWatch), findsOneWidget);
    expect(tester.takeException(), isNull);
    if (Platform.isAndroid) {
      await binding.convertFlutterSurfaceToImage();
      await tester.pump();
    }
    await binding.takeScreenshot('chat-discover-top');

    await tester.scrollUntilVisible(
      find.text(chat.channelDiscoverTitle),
      160,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text(chat.discoverNearbyPeople), findsOneWidget);
    expect(find.text(chat.channelDiscoverTitle), findsOneWidget);
    await binding.takeScreenshot('chat-discover-nearby');

    await tester.pumpWidget(_chatApp(const ServicesPage()));
    await tester.pumpAndSettle();
    expect(find.text(chat.profileRedPacket), findsOneWidget);
    expect(find.text(chat.profileCardPack), findsOneWidget);
    expect(tester.takeException(), isNull);
    await binding.takeScreenshot('chat-me-services');

    var settings = const LiveBeautySettings();
    await tester.pumpWidget(
      Builder(
        builder: (_) => MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale('en'),
          supportedLocales: wallet.S.delegate.supportedLocales,
          localizationsDelegates: [
            wallet.S.delegate,
            ...S.localizationsDelegates,
          ],
          theme: ThemeData.dark(),
          home: Scaffold(
            backgroundColor: Colors.black,
            body: SafeArea(
              child: LiveBeautySheet(
                initial: settings,
                onChanged: (value) => settings = value,
                onCompareChanged: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final labels = wallet.S.of(tester.element(find.byType(LiveBeautySheet)));
    expect(find.text(labels.g_ui3_live_smooth), findsOneWidget);
    expect(find.text(labels.g_ui3_live_brighten), findsOneWidget);
    expect(find.text(labels.g_ui3_live_rosy), findsOneWidget);
    expect(find.text(labels.g_ui3_live_hold_compare), findsOneWidget);
    expect(tester.takeException(), isNull);
    await binding.takeScreenshot('chat-live-beauty');
  });
}

Widget _chatApp(Widget home) => MaterialApp(
  debugShowCheckedModeBanner: false,
  localizationsDelegates: S.localizationsDelegates,
  supportedLocales: S.supportedLocales,
  locale: const Locale('en'),
  theme: ThemeData.dark(),
  home: home,
);
