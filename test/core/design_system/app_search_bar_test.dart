import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import '../../helpers/widget_test_helpers.dart';

void main() {
  Widget bar({
    required TextEditingController controller,
    ValueChanged<String>? onChanged,
    VoidCallback? onClear,
    VoidCallback? onClose,
    VoidCallback? onSearch,
    Widget? trailing,
  }) {
    return AppSearchBar(
      controller: controller,
      hint: 'Search',
      onChanged: onChanged,
      onClear: onClear,
      onClose: onClose,
      onSearch: onSearch,
      trailing: trailing,
    );
  }

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('search icons follow brand color in ${mode.name} theme', (
      tester,
    ) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        wrapForTest(bar(controller: controller), themeMode: mode),
      );
      await tester.pumpAndSettle();

      final c = AppColorTokens.of(tester.element(find.byType(AppSearchBar)));
      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      expect(
        tester.widget<Icon>(find.byIcon(Icons.search_rounded)).color,
        c.brand,
      );
      expect(
        tester.widget<Icon>(find.byIcon(Icons.close_rounded)).color,
        c.brand,
      );
    });
  }

  testWidgets('clear button is always visible and clears query', (
    tester,
  ) async {
    final controller = TextEditingController();
    final changed = <String>[];
    var cleared = 0;
    await tester.pumpWidget(
      wrapForTest(
        bar(
          controller: controller,
          onChanged: changed.add,
          onClear: () => cleared++,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Even with an empty field the close icon is present for uniform layout.
    expect(find.byIcon(Icons.close_rounded), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'n42');
    await tester.pumpAndSettle();
    expect(controller.text, 'n42');

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(controller.text, isEmpty);
    expect(changed, contains(''));
    expect(cleared, 1);
  });

  testWidgets(
    'onClose overrides clear behavior and magnifier triggers search',
    (tester) async {
      final controller = TextEditingController(text: 'abc');
      var closed = 0;
      var searched = 0;
      await tester.pumpWidget(
        wrapForTest(
          bar(
            controller: controller,
            onClose: () => closed++,
            onSearch: () => searched++,
            trailing: const Text('.eth'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      expect(closed, 1);
      expect(controller.text, 'abc');

      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();
      expect(searched, 1);
      expect(find.text('.eth'), findsOneWidget);
    },
  );
}
