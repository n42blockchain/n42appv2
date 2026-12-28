import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/widgets/app_button.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/add_watch_wallet_page.dart';
import 'package:n42_wallet/generated/l10n.dart';

void main() {
  testWidgets(
    'AddWatchWalletPage respects right safe-area inset (iPhone Duo status bar)',
    (tester) async {
      const rightInset = 60.0;
      final screenWidth =
          tester.view.physicalSize.width / tester.view.devicePixelRatio;
      final padding = MediaQueryData.fromView(tester.view).padding;

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              S.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            home: MediaQuery(
              data: MediaQueryData.fromView(tester.view).copyWith(
                padding: padding.copyWith(right: rightInset),
              ),
              child: const AddWatchWalletPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final limit = screenWidth - rightInset;
      expect(
        tester.getRect(find.byType(AppButton)).right,
        lessThanOrEqualTo(limit),
      );
      final fields = find.byType(TextField);
      expect(fields, findsNWidgets(2));
      for (var i = 0; i < fields.evaluate().length; i++) {
        expect(tester.getRect(fields.at(i)).right, lessThanOrEqualTo(limit));
      }
    },
  );
}
