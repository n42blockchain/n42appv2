import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

void main() {
  testWidgets(
    'AppDialog uses themed Material dialog on iOS instead of Cupertino sheet',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final theme = ThemeAdapter.buildLight(ThemeAdapter.defaultAccent);

      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => AppDialog.show(
                  context,
                  title: 'Clear All History',
                  message: 'Clear all browsing history?',
                  cancelText: 'Cancel',
                  confirmText: 'Confirm',
                  danger: true,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.bySubtype<AlertDialog>(), findsOneWidget);
      expect(find.byType(CupertinoAlertDialog), findsNothing);
      expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);

      final tokens = AppColorTokens.of(
        tester.element(find.bySubtype<AlertDialog>()),
      );
      final cancel = tester.widget<TextButton>(
        find.descendant(
          of: find.bySubtype<AlertDialog>(),
          matching: find.byType(TextButton),
        ),
      );
      expect(cancel.style?.backgroundColor?.resolve({}), tokens.brandSubtle);
      expect(cancel.style?.foregroundColor?.resolve({}), tokens.brandOnTint);
      expect(
        cancel.style?.minimumSize?.resolve({})?.height,
        greaterThanOrEqualTo(44),
      );

      final confirm = tester.widget<FilledButton>(
        find.descendant(
          of: find.bySubtype<AlertDialog>(),
          matching: find.byType(FilledButton),
        ),
      );
      expect(confirm.style?.backgroundColor?.resolve({}), tokens.dangerFill);
      expect(confirm.style?.foregroundColor?.resolve({}), Colors.white);
    },
  );

  testWidgets(
    'non-danger AppDialog confirm button has readable themed contrast',
    (tester) async {
      for (final dark in [false, true]) {
        for (final accent in [
          ThemeAdapter.defaultAccent,
          const Color(0xFF10B981),
        ]) {
          final theme = dark
              ? ThemeAdapter.buildDark(accent)
              : ThemeAdapter.buildLight(accent);
          await tester.pumpWidget(
            MaterialApp(
              theme: theme,
              home: Scaffold(
                body: Builder(
                  builder: (context) => TextButton(
                    onPressed: () => AppDialog.show(
                      context,
                      title: 'Confirm action',
                      message: 'Proceed?',
                      cancelText: 'Cancel',
                      confirmText: 'OK',
                    ),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          );
          await tester.tap(find.text('open'));
          await tester.pumpAndSettle();

          final tokens = AppColorTokens.of(
            tester.element(find.bySubtype<AlertDialog>()),
          );
          final confirm = tester.widget<FilledButton>(
            find.descendant(
              of: find.bySubtype<AlertDialog>(),
              matching: find.byType(FilledButton),
            ),
          );
          final bg = confirm.style?.backgroundColor?.resolve({});
          final fg = confirm.style?.foregroundColor?.resolve({});
          expect(bg, tokens.brandFill);
          expect(fg, tokens.onBrandFill);
          expect(
            AppContrast.ratio(fg!, bg!),
            greaterThanOrEqualTo(AppContrast.minText),
            reason:
                'confirm label must stay visible on its fill in ${dark ? 'dark' : 'light'} theme',
          );
          await tester.tap(find.text('OK'));
          await tester.pumpAndSettle();
        }
      }
    },
  );
}
