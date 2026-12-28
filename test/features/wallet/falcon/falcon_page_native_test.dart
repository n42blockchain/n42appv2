import 'dart:convert';
import 'dart:ffi' show DynamicLibrary;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_crypto.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_page.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_vault.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_transaction.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:web3dart/web3dart.dart' show hexToBytes;

class _Auth extends LocalAuthPlatform {
  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final path = Platform.environment['N42_PQ_LIBRARY'];
  if (path == null) {
    test(
      'native Falcon page requires host library',
      () {},
      skip: 'Set N42_PQ_LIBRARY',
    );
    return;
  }
  testWidgets('offline signing needs no RPC and still requires confirmation', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    final crypto = FalconCrypto(DynamicLibrary.open(path));
    final vault = FalconVault(crypto, 'offline-owner');
    await tester.runAsync(vault.create);
    final originalAuth = LocalAuthPlatform.instance;
    LocalAuthPlatform.instance = _Auth();
    addTearDown(() => LocalAuthPlatform.instance = originalAuth);
    await tester.binding.setSurfaceSize(const Size(900, 3000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [S.delegate],
        home: FalconPage(
          walletScope: 'offline-owner',
          isOwnerCurrent: () => true,
          vaultFactory: (_) => vault,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Review and send'),
          )
          .onPressed,
      isNull,
    );
    expect(find.text('Falcon-512 · Address'), findsOneWidget);
    for (final entry in {
      'rpc': '',
      'recipient': '0x2222222222222222222222222222222222222222',
      'valueWei': '1',
      'gas': '21000',
      'nonce': '0',
      'tipCap': '1',
      'feeCap': '2',
    }.entries) {
      final field = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.labelText == entry.key,
      );
      await tester.ensureVisible(field);
      await tester.enterText(field, entry.value);
    }
    tester.testTextInput.hide();
    await tester.ensureVisible(find.text('Review and sign offline'));
    await tester.tap(find.text('Review and sign offline'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm offline signature'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Copy result'), findsNothing);
    await tester.tap(find.text('Review and sign offline'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Copy result'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    final encoded = tester
        .widgetList<SelectableText>(find.byType(SelectableText))
        .map((w) => w.data)
        .whereType<String>()
        .singleWhere((s) => s.startsWith('{'));
    final result = jsonDecode(encoded) as Map<String, dynamic>;
    expect(result['format'], 'n42-pq-offline-signature-v1');
    final key = await tester.runAsync(vault.publicKey);
    final tx = FalconTransaction(
      chainId: BigInt.from(94),
      nonce: BigInt.zero,
      recipient: '0x2222222222222222222222222222222222222222',
      value: BigInt.one,
      gas: BigInt.from(21000),
      tipCap: BigInt.one,
      feeCap: BigInt.two,
      publicKey: key!,
    );
    expect(
      crypto.verify(key, tx.digest, hexToBytes(result['signature'] as String)),
      isTrue,
    );
    expect(
      hexToBytes(result['rawTransaction'] as String),
      tx.encodeSigned(hexToBytes(result['signature'] as String)),
    );
    await tester.tap(find.text('Address proof'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('proofSender')),
      tx.sender,
    );
    await tester.enterText(find.byKey(const ValueKey('signedInput')), encoded);
    await tester.ensureVisible(find.text('Verify signed transfer'));
    await tester.tap(find.text('Verify signed transfer'));
    await tester.pumpAndSettle();
    expect(find.text('Signature verified'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('proofSender')),
      tx.recipient,
    );
    await tester.tap(find.text('Verify signed transfer'));
    await tester.pumpAndSettle();
    expect(find.text('Invalid or expired proof or signature'), findsOneWidget);
    expect(find.text('Signature verified'), findsNothing);
    await tester.pumpAndSettle();
    final rpcField = find.byWidgetPredicate(
      (w) => w is TextField && w.decoration?.labelText == 'rpc',
    );
    await tester.enterText(rpcField, 'https://other.example');
    await tester.pumpAndSettle();
    for (final key in ['gas', 'nonce', 'tipCap', 'feeCap']) {
      final field = find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.labelText == key,
      );
      expect(
        tester.widget<TextField>(field).controller!.text,
        isEmpty,
        reason: key,
      );
    }
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets(
    'proof requires confirmation and is consumed once by the verifier',
    (tester) async {
      FlutterSecureStorage.setMockInitialValues({});
      final vault = FalconVault(
        FalconCrypto(DynamicLibrary.open(path)),
        'proof-owner',
      );
      await tester.runAsync(vault.create);
      final originalAuth = LocalAuthPlatform.instance;
      LocalAuthPlatform.instance = _Auth();
      addTearDown(() => LocalAuthPlatform.instance = originalAuth);
      await tester.binding.setSurfaceSize(const Size(900, 4200));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: const [S.delegate],
          home: FalconPage(
            walletScope: 'proof-owner',
            isOwnerCurrent: () => true,
            vaultFactory: (_) => vault,
          ),
        ),
      );
      await tester.pumpAndSettle();
      Future<void> tap(String label) async {
        final button = find.text(label).last;
        await tester.ensureVisible(button);
        await tester.tap(button);
        await tester.pumpAndSettle();
      }

      final sender = tester
          .widgetList<SelectableText>(find.byType(SelectableText))
          .map((e) => e.data!)
          .singleWhere((s) => s.startsWith('0x') && s.length == 42);
      await tap('Address proof');
      await tester.enterText(find.byKey(const ValueKey('proofSender')), sender);
      await tap('New challenge (5 min)');
      await tap('Sign challenge');
      expect(find.text('Confirm offline signature'), findsOneWidget);
      await tap('Sign');
      final proof = tester
          .widgetList<SelectableText>(find.byType(SelectableText))
          .map((e) => e.data!)
          .singleWhere((s) => s.contains('n42-falcon-address-proof-v1'));
      await tester.enterText(find.byKey(const ValueKey('signedInput')), proof);
      await tap('Verify address proof');
      expect(find.text('Signature verified'), findsOneWidget);
      await tap('Verify address proof');
      expect(
        find.text('Invalid or expired proof or signature'),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
    },
  );
  testWidgets('copy rechecks owner before a stale page can export its result', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    final vault = FalconVault(
      FalconCrypto(DynamicLibrary.open(path)),
      'copy-owner',
    );
    await tester.runAsync(vault.create);
    var ownerCurrent = true;
    final originalAuth = LocalAuthPlatform.instance;
    LocalAuthPlatform.instance = _Auth();
    addTearDown(() => LocalAuthPlatform.instance = originalAuth);
    var clipboardWrites = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') clipboardWrites++;
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [S.delegate],
        home: FalconPage(
          walletScope: 'copy-owner',
          isOwnerCurrent: () => ownerCurrent,
          vaultFactory: (_) => vault,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byWidgetPredicate(
        (widget) => widget is TextField && widget.obscureText,
      ),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) => widget is TextField && widget.obscureText,
      ),
      'long-test-password',
    );
    tester.testTextInput.hide();
    await tester.scrollUntilVisible(
      find.text('Export encrypted backup'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.runAsync(() async {
      await tester.tap(find.text('Export encrypted backup'));
      // This asserts ownership, not KDF performance. Keep the real 310,000
      // iterations and allow for CPU contention in the full native suite.
      final elapsed = Stopwatch()..start();
      while (find.text('Copy result').evaluate().isEmpty) {
        if (elapsed.elapsed > const Duration(seconds: 90)) {
          fail('Backup export did not finish');
        }
        await Future<void>.delayed(const Duration(milliseconds: 20));
        // Build offscreen lazy children while the real KDF finishes.
        await tester.pump();
        final scroll = tester.state<ScrollableState>(
          find.byType(Scrollable).first,
        );
        scroll.position.jumpTo(scroll.position.maxScrollExtent);
      }
    });
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Copy result'));
    await tester.tap(find.text('Copy result'));
    expect(clipboardWrites, 1);
    // No frame/rebuild between identity change and tapping the old control.
    ownerCurrent = false;
    await tester.tap(find.text('Copy result'));
    expect(clipboardWrites, 1);
    await tester.pumpWidget(const SizedBox());
  }, timeout: const Timeout(Duration(minutes: 2)));
}
