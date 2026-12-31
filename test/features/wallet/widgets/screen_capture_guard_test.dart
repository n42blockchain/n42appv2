import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/widgets/screen_capture_guard.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  const words = ['abandon', 'about'];
  late List<bool> calls;

  setUp(() {
    calls = [];
    final original = ScreenCaptureGuard.apply;
    ScreenCaptureGuard.apply = (block) async => calls.add(block);
    addTearDown(() => ScreenCaptureGuard.apply = original);
  });

  testWidgets('revealed words block capture until they leave the screen', (
    tester,
  ) async {
    await tester.pumpWidget(wrapForTest(const MnemonicWordGrid(words: words)));
    await tester.pumpAndSettle();
    expect(calls, [true]);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(calls, [true, false]);
  });

  testWidgets('checking the words blocks capture as well', (tester) async {
    await tester.pumpWidget(
      wrapForTest(
        MnemonicConfirm(
          words: words,
          picked: const [],
          pool: const [],
          onPick: (_) {},
          onRemove: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(calls, [true]);
  });

  testWidgets('replacing one word grid with another keeps the block', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(const MnemonicWordGrid(key: Key('a'), words: words)),
    );
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      wrapForTest(const MnemonicWordGrid(key: Key('b'), words: words)),
    );
    await tester.pumpAndSettle();
    expect(calls, [true]);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(calls, [true, false]);
  });
}
