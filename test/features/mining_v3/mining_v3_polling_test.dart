import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/mining_v3/pages/mining_v3_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('a hidden or covered page stops polling the native miner', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    var reads = 0;
    const channel = MethodChannel('n42/mobileverify');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      reads++;
      return '{"running":true,"phase":"mining","endpoint":"http://n",'
          '"startedAtMs":${DateTime.now().millisecondsSinceEpoch}}';
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final tab = ValueNotifier(0);
    final navigator = GlobalKey<NavigatorState>();

    Future<int> readsDuring(int seconds) async {
      final before = reads;
      for (var i = 0; i < seconds; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      return reads - before;
    }

    await tester.pumpWidget(
      wrapForTest(
        Navigator(
          key: navigator,
          onGenerateRoute: (_) => MaterialPageRoute(
            builder: (_) => ValueListenableBuilder(
              valueListenable: tab,
              builder: (_, index, _) => IndexedStack(
                index: index,
                children: const [MiningV3Page(), SizedBox()],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(await readsDuring(5), greaterThanOrEqualTo(4));

    tab.value = 1;
    await tester.pump();
    expect(await readsDuring(5), 0, reason: 'hidden tab');

    tab.value = 0;
    await tester.pump();
    expect(await readsDuring(5), greaterThanOrEqualTo(4), reason: 'back');

    navigator.currentState!.push(
      MaterialPageRoute(builder: (_) => const Scaffold()),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(await readsDuring(5), 0, reason: 'covered by a route');
    await tester.pumpWidget(const SizedBox());
  });
}
