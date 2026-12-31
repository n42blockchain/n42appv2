import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/home/setting/update_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const channel = MethodChannel('ai.n42.www/updates');
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  for (final store in ['play', 'appStore', 'testFlight']) {
    testWidgets('$store offers only its store', (tester) async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'status');
        return {'channel': store};
      });
      await tester.pumpWidget(const MaterialApp(home: UpdateSettings()));
      await tester.pumpAndSettle();
      expect(find.byType(SwitchListTile), findsNothing);
      expect(find.text('Check now'), findsNothing);
      expect(
        find.text(
          'Open ${store == 'play'
              ? 'Google Play'
              : store == 'testFlight'
              ? 'TestFlight'
              : 'App Store'}',
        ),
        findsOneWidget,
      );
    });
  }

  testWidgets('Play checks for an official in-app update', (tester) async {
    final commands = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      commands.add(call.method);
      if (call.method == 'status') return {'channel': 'play'};
      return true;
    });
    await tester.pumpWidget(const MaterialApp(home: UpdateSettings()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open Google Play'));
    await tester.pumpAndSettle();
    expect(commands, ['status', 'playUpdate', 'status']);
  });

  testWidgets('minimum check does not download without opt-in', (tester) async {
    final commands = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      commands.add(call.method);
      if (call.method == 'status') {
        return {'channel': 'website', 'required': true, 'ready': 42};
      }
      return true;
    });
    final state = await UpdateStatus.read();
    expect(await state!.belowMinimum(), isTrue);
    await tester.pumpWidget(const MaterialApp(home: UpdateSettings()));
    await tester.pumpAndSettle();
    expect(find.text('Wallet update required'), findsOneWidget);
    expect(commands, ['status', 'minimum', 'status']);
  });

  testWidgets('website waits for consent and never installs on resume', (
    tester,
  ) async {
    var enabled = false;
    var allowed = false;
    final commands = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'status') {
        return {
          'channel': 'website',
          'enabled': enabled,
          'allowed': allowed,
          'ready': 42,
        };
      }
      commands.add(call.method);
      if (call.method == 'configure') enabled = call.arguments as bool;
      return null;
    });
    await tester.pumpWidget(const MaterialApp(home: UpdateSettings()));
    await tester.pumpAndSettle();
    expect(commands, isEmpty);
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(commands, ['configure', 'permission']);
    allowed = true;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(commands, isNot(contains('install')));
    await tester.tap(find.text('Install update'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(commands, ['configure', 'permission', 'install', 'configure']);
    expect(enabled, isFalse);
  });
}
