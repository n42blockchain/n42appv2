import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/app_color_tokens.dart';
import 'package:n42_wallet/core/design_system/app_contrast.dart';
import 'package:n42_wallet/core/design_system/widgets/app_button.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

void main() {
  const accents = [
    Color(0xFF007AFF),
    Color(0xFFE91E63),
  ];

  for (final dark in [false, true]) {
    for (final accent in accents) {
      testWidgets(
        'secondary AppButton border and label follow accent '
        '(dark=$dark, accent=$accent)',
        (tester) async {
          final theme = dark
              ? ThemeAdapter.buildDark(accent)
              : ThemeAdapter.buildLight(accent);
          await tester.pumpWidget(
            MaterialApp(
              theme: theme,
              home: Scaffold(
                body: AppButton(
                  label: 'Add Wallet',
                  variant: AppButtonVariant.secondary,
                  onPressed: () {},
                ),
              ),
            ),
          );

          final element = tester.element(find.byType(AppButton));
          final c = AppColorTokens.of(element);
          final primary = Theme.of(element).colorScheme.primary;
          final button = tester.widget<OutlinedButton>(
            find.byType(OutlinedButton),
          );
          expect(button.style!.side!.resolve({})!.color, primary);
          expect(button.style!.foregroundColor!.resolve({}), c.brandOnTintAt(0));
          expect(
            DefaultTextStyle.of(tester.element(find.text('Add Wallet')))
                .style
                .color,
            c.brandOnTintAt(0),
          );
        },
      );

      testWidgets(
        'bare OutlinedButton theme border and label follow accent '
        '(dark=$dark, accent=$accent)',
        (tester) async {
          final theme = dark
              ? ThemeAdapter.buildDark(accent)
              : ThemeAdapter.buildLight(accent);
          await tester.pumpWidget(
            MaterialApp(
              theme: theme,
              home: Scaffold(
                body: OutlinedButton(
                  onPressed: () {},
                  child: const Text('Retry'),
                ),
              ),
            ),
          );

          final context = tester.element(find.byType(OutlinedButton));
          final primary = Theme.of(context).colorScheme.primary;
          final colors = AppThemeUtils.palette(
            dark ? Brightness.dark : Brightness.light,
            accent,
          );
          final background = colors[AppThemeKeys.backGroundColor.name]!;
          final surface = colors[AppThemeKeys.itemBgColor.name]!;
          final expectedText = AppContrast.ensure(
            primary,
            [background, surface],
            darken: !dark,
          );
          final outlinedStyle = Theme.of(context).outlinedButtonTheme.style!;
          expect(outlinedStyle.side!.resolve({})!.color, primary);
          expect(outlinedStyle.foregroundColor!.resolve({}), expectedText);
          expect(
            DefaultTextStyle.of(tester.element(find.text('Retry'))).style.color,
            expectedText,
          );
        },
      );
    }
  }
}
