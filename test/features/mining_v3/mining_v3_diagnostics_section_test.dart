import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/mining_v3/mining_v3_nodes.dart';
import 'package:n42_wallet/features/mining_v3/mobileverify_probe.dart';
import 'package:n42_wallet/features/mining_v3/widgets/mining_v3_diagnostics_section.dart';

void main() {
  final us1 = miningV3Nodes.first;

  Future<MobileVerifyProbeResult> fakeProbe(
    MobileVerifyProbeConfig config,
    void Function(String line) log,
  ) async {
    log('session open at ${config.baseUrl} (${config.chain})');
    log('head 42 abc');
    return const MobileVerifyProbeResult.passed(null, 2);
  }

  Future<void> mount(
    WidgetTester tester, {
    required String selectedId,
    bool enabled = true,
    MiningV3ProbeRunner? runner,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MiningV3DiagnosticsSection(
            selectedId: selectedId,
            autoNode: us1,
            enabled: enabled,
            runProbe: runner ?? fakeProbe,
          ),
        ),
      ),
    );
  }

  void expectNoAddressShown() {
    for (final node in miningV3Nodes) {
      expect(find.textContaining(Uri.parse(node.url).host), findsNothing);
    }
    expect(find.textContaining('http'), findsNothing);
  }

  testWidgets('probes the selected node and masks addresses in the log', (
    tester,
  ) async {
    final fsn = miningV3NodeById('fsn-2')!;
    await mount(tester, selectedId: fsn.id);

    expect(find.text('Verify one block against Falkenstein 2'), findsOneWidget);
    expectNoAddressShown();

    await tester.tap(find.byKey(const ValueKey('mining_v3_verify_one_block')));
    await tester.pumpAndSettle();

    expect(find.text('PASS: 2 signers'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('mining_v3_verify_log')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Falkenstein 2'), findsWidgets);
    expectNoAddressShown();
    expect(tester.takeException(), isNull);
  });

  testWidgets('diagnostics is disabled while mining is active', (tester) async {
    await mount(tester, selectedId: miningV3AutoNodeId, enabled: false);
    final button = tester.widget<OutlinedButton>(
      find.byKey(const ValueKey('mining_v3_verify_one_block')),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('logs use the resolved automatic node name', (tester) async {
    await mount(tester, selectedId: miningV3AutoNodeId);
    await tester.tap(find.byKey(const ValueKey('mining_v3_verify_one_block')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mining_v3_verify_log')));
    await tester.pumpAndSettle();
    expect(find.textContaining(us1.name), findsWidgets);
    expectNoAddressShown();
  });
}
