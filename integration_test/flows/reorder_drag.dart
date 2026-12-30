import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> dragItemDownTwo(
  WidgetTester tester, {
  required String itemKey,
  required IconData dragIcon,
  required String thirdItemKey,
}) async {
  final source = find.descendant(
    of: find.byKey(ValueKey<String>(itemKey)),
    matching: find.byIcon(dragIcon),
  );
  final destination = find.byKey(ValueKey<String>(thirdItemKey));
  expect(source.hitTestable(), findsOneWidget);
  final delta =
      tester.getCenter(destination) -
      tester.getCenter(source) +
      const Offset(0, 24);
  await tester.timedDrag(source, delta, const Duration(milliseconds: 900));
  await tester.pump(const Duration(seconds: 1));
  expect(tester.takeException(), isNull, reason: 'drag $itemKey down two rows');
}

Future<void> dragItemToTop(
  WidgetTester tester, {
  required String itemKey,
  required IconData dragIcon,
  required String topItemKey,
}) async {
  final source = find.descendant(
    of: find.byKey(ValueKey<String>(itemKey)),
    matching: find.byIcon(dragIcon),
  );
  final destination = find.byKey(ValueKey<String>(topItemKey));
  final delta =
      tester.getCenter(destination) -
      tester.getCenter(source) -
      const Offset(0, 24);
  await tester.timedDrag(source, delta, const Duration(milliseconds: 900));
  await tester.pump(const Duration(seconds: 1));
  expect(tester.takeException(), isNull, reason: 'drag $itemKey back to top');
}
