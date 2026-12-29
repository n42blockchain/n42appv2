import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/home/widgets/auto_lock_overlay.dart';
import 'package:n42_wallet/core/security/auto_lock_service.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('lock hides the focused route and preserves its draft', (
    tester,
  ) async {
    final service = AutoLockService.instance;
    await service.setEnabled(true);
    addTearDown(() => service.setEnabled(false));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        builder: (_, child) => AutoLockGate(child: child!),
        home: const Scaffold(body: TextField()),
      ),
    );
    await tester.enterText(find.byType(TextField), 'draft');
    await tester.pump();
    service.onBackground();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(AutoLockOverlay), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(tester.testTextInput.isVisible, isFalse);
    service.unlock();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('draft'), findsOneWidget);
  });

  test('background auto-lock is opt-in and gates until unlock', () async {
    final service = AutoLockService.instance;
    await service.load();
    expect(service.enabled.value, isFalse);
    expect(service.locked.value, isFalse);

    service.onBackground();
    expect(service.locked.value, isFalse);

    await service.setEnabled(true);
    expect(service.enabled.value, isTrue);
    service.onBackground();
    expect(service.locked.value, isTrue);

    service.unlock();
    expect(service.locked.value, isFalse);

    // Disabling clears an active lock and persists the choice.
    service.onBackground();
    await service.setEnabled(false);
    expect(service.locked.value, isFalse);
    await service.load();
    expect(service.enabled.value, isFalse);
  });
}
