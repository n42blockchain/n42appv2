import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import '../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('content-sized chips stay on one Wrap row and report taps', (
    tester,
  ) async {
    bool? selected;
    await tester.pumpWidget(
      wrapForTest(
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            AppFilterChip(
              label: 'All',
              selected: true,
              onSelected: (value) => selected = value,
            ),
            const AppFilterChip(label: 'Certified', selected: false),
            const AppFilterChip(label: 'Awaiting certificate', selected: false),
            const AppFilterChip(label: 'Needs attention', selected: false),
          ],
        ),
      ),
    );

    final chips = find.byType(AppFilterChip);
    expect(chips, findsNWidgets(4));

    final firstSize = tester.getSize(chips.at(0));
    expect(firstSize.width, greaterThanOrEqualTo(AppFilterChip.minChipWidth));
    expect(firstSize.width, lessThan(200));
    expect(firstSize.height, greaterThanOrEqualTo(44));

    final tops = [
      for (var i = 0; i < 4; i++) tester.getTopLeft(chips.at(i)).dy,
    ];
    expect(
      tops.where((dy) => (dy - tops.first).abs() < 1).length,
      greaterThanOrEqualTo(2),
    );

    await tester.tap(chips.at(0));
    expect(selected, isFalse);
    expect(tester.takeException(), isNull);
  });
}
