import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/splash/splash_page.dart';

void main() {
  testWidgets('hands over once init and the entrance animation are done', (
    tester,
  ) async {
    final init = Completer<void>();
    var done = false;
    await tester.pumpWidget(
      MaterialApp(
        home: SplashPage(
          onInit: () => init.future,
          onComplete: () => done = true,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(done, isFalse, reason: 'init is still running');
    init.complete();
    await tester.pump();
    expect(done, isTrue, reason: 'no extra delay after init');
  });

  testWidgets('the logo asset exists in the bundle', (tester) async {
    await tester.pumpWidget(MaterialApp(home: SplashPage(onComplete: () {})));
    final image = tester.widget<Image>(find.byType(Image)).image as AssetImage;
    final data = await rootBundle.load(image.assetName);
    expect(data.lengthInBytes, greaterThan(0));
    await tester.pump(const Duration(seconds: 1));
  });
}
