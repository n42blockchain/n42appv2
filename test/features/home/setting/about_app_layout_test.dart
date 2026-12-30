import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/home/setting/about_app.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

void main() {
  testWidgets('About App shows a two-column link grid with un-tinted icons', (
    tester,
  ) async {
    PackageInfo.setMockInitialValues(
      appName: 'N42',
      packageName: 'ai.n42.www',
      version: '2.5.0',
      buildNumber: '100',
      buildSignature: '',
    );
    tester.view.physicalSize = const Size(750, 1624);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        theme: ThemeAdapter.buildDark(ThemeAdapter.defaultAccent),
        home: const AboutApp(),
      ),
    );
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(tester.takeException(), isNull);
    expect(find.text('N42'), findsOneWidget);
    expect(find.text('v 2.5.0 (100)'), findsOneWidget);
    expect(find.text(S.current.g_key_v_k4), findsNothing);

    final linkIcons = tester
        .widgetList<Image>(find.byType(Image))
        .where((image) => image.width == 28 && image.height == 28)
        .toList();
    expect(linkIcons.length, 14, reason: 'Website + 13 social channels');
    expect(
      linkIcons.every((image) => image.color == null),
      isTrue,
      reason:
          'social PNGs carry their own dark tile and white glyph; tinting '
          'them collapses the contrast',
    );

    for (final label in [
      S.current.g_key_m_9,
      'Twitter',
      'Telegram',
      'Discord',
      'Youtube',
      'Reddit',
      'Instagram',
      'TikTok',
      'Snapchat',
      'LinkedIn',
      'WhatsApp',
      'Medium',
      'LINE',
      'Bluesky',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
  });
}
