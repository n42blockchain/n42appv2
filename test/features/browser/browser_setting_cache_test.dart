import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/browser/pages/browser_setting.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../helpers/widget_test_helpers.dart';

class _FakeWebViewController extends Fake implements WebViewController {
  bool clearedCache = false;
  bool clearedLocalStorage = false;

  @override
  Future<void> clearCache() async {
    clearedCache = true;
  }

  @override
  Future<void> clearLocalStorage() async {
    clearedLocalStorage = true;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('PonnamKarthik/fluttertoast'),
          (_) async => true,
        );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('PonnamKarthik/fluttertoast'),
          null,
        );
  });

  testWidgets('clear browser cache clears both HTTP cache and local storage', (
    tester,
  ) async {
    final controller = _FakeWebViewController();
    await tester.pumpWidget(
      wrapForTest(BrowserSetting(webViewController: controller)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Clear Browser Cache'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Clear cached site data for the browser?'),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm'));
    await tester.pumpAndSettle();

    expect(controller.clearedCache, isTrue);
    expect(controller.clearedLocalStorage, isTrue);
    // Fluttertoast schedules a 7s dismissal timer in Dart.
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('canceling leaves browser cache untouched', (tester) async {
    final controller = _FakeWebViewController();
    await tester.pumpWidget(
      wrapForTest(BrowserSetting(webViewController: controller)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Clear Browser Cache'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    expect(controller.clearedCache, isFalse);
    expect(controller.clearedLocalStorage, isFalse);
    expect(tester.takeException(), isNull);
  });
}
