import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/mining_v3/pages/mobileverify_debug_page.dart';

void main() {
  testWidgets('URL and chain fields have vertical spacing', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MobileVerifyDebugPage()));

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));

    final url = tester.widget<TextField>(fields.at(0));
    final chain = tester.widget<TextField>(fields.at(1));
    final urlCenter = tester.getCenter(fields.at(0));
    final chainCenter = tester.getCenter(fields.at(1));

    expect(url.controller!.text, isNotEmpty);
    expect(chain.controller!.text, isNotEmpty);
    expect(
      chainCenter.dy - urlCenter.dy,
      greaterThan(AppSpacing.space8),
      reason: 'the two inputs must not be flush against each other',
    );
  });
}
