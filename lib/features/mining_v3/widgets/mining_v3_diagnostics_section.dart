// Debug-only diagnostics for mining v3: runs one verification round against
// the node currently highlighted in the settings sheet. Node addresses are
// never rendered — every line is masked before it reaches the UI.

import 'package:flutter/material.dart';
import 'package:flutter_mining/mobileverify.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/storage/secure_preferences.dart';
import 'package:n42_wallet/features/mining_v3/mining_v3_engine.dart';
import 'package:n42_wallet/features/mining_v3/mining_v3_nodes.dart';
import 'package:n42_wallet/features/mining_v3/mobileverify_probe.dart';

/// Test seam: inject a fake probe so the widget never touches the plugin.
typedef MiningV3ProbeRunner = Future<MobileVerifyProbeResult> Function(
  MobileVerifyProbeConfig config,
  void Function(String line) log,
);

Future<MobileVerifyProbeResult> _defaultProbeRunner(
  MobileVerifyProbeConfig config,
  void Function(String line) log,
) {
  final probe = MobileVerifyProbe(
    api: MethodChannelMobileVerify(),
    store: FlutterSecureStore(),
  );
  return probe.run(config, log);
}

class MiningV3DiagnosticsSection extends StatefulWidget {
  const MiningV3DiagnosticsSection({
    super.key,
    required this.selectedId,
    required this.autoNode,
    this.enabled = true,
    this.runProbe = _defaultProbeRunner,
  });

  /// [miningV3AutoNodeId] or the id of the node highlighted in the sheet.
  final String selectedId;
  final MiningV3Node autoNode;
  final bool enabled;
  final MiningV3ProbeRunner runProbe;

  @override
  State<MiningV3DiagnosticsSection> createState() =>
      _MiningV3DiagnosticsSectionState();
}

class _MiningV3DiagnosticsSectionState
    extends State<MiningV3DiagnosticsSection> {
  final _log = <String>[];
  bool _running = false;
  MobileVerifyProbeResult? _result;

  String get _baseUrl => miningV3UrlOverride.isNotEmpty
      ? miningV3UrlOverride
      : (miningV3NodeById(widget.selectedId) ?? widget.autoNode).url;

  String get _nodeLabel =>
      miningV3NodeByUrl(_baseUrl, selectedId: widget.selectedId)?.name ??
      'Custom node';

  /// Replaces every known node URL first, then the resolved URL (covers a
  /// build-time override, which has no entry in [miningV3Nodes]).
  String _mask(String line) =>
      miningV3HideNodeAddresses(line).replaceAll(_baseUrl, _nodeLabel);

  Future<void> _run() async {
    if (!widget.enabled || _running) return;
    setState(() {
      _running = true;
      _result = null;
      _log.clear();
    });
    final result = await widget.runProbe(
      MobileVerifyProbeConfig(baseUrl: _baseUrl, chain: miningV3DefaultChain),
      (line) {
        if (mounted) setState(() => _log.add(_mask(line)));
      },
    );
    if (!mounted) return;
    setState(() {
      _running = false;
      _result = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final result = _result;
    final enabled = widget.enabled && !_running;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: AppSpacing.space4),
        Divider(height: 1),
        SizedBox(height: AppSpacing.space4),
        Text(
          'Diagnostics (debug)',
          style: AppTypography.bodySm.copyWith(color: c.textPrimary),
        ),
        Text(
          'Verify one block against $_nodeLabel',
          style: AppTypography.caption.copyWith(color: c.textSecondary),
        ),
        SizedBox(height: AppSpacing.space2),
        OutlinedButton(
          key: const ValueKey('mining_v3_verify_one_block'),
          onPressed: enabled ? _run : null,
          child: Text(_running ? 'Running…' : 'Verify one block'),
        ),
        if (result != null) ...[
          SizedBox(height: AppSpacing.space2),
          Text(
            result.passed
                ? 'PASS: ${result.signers} signers'
                : 'FAIL: ${_mask(result.failure ?? '')}',
            style: AppTypography.bodySm.copyWith(
              color: result.passed ? c.success : c.danger,
            ),
          ),
        ],
        if (_log.isNotEmpty) ...[
          SizedBox(height: AppSpacing.space2),
          ExpansionTile(
            key: const ValueKey('mining_v3_verify_log'),
            title: Text(
              'Log (${_log.length})',
              style: AppTypography.bodySm.copyWith(color: c.textPrimary),
            ),
            children: [
              for (final line in _log)
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppSpacing.space2 / 2,
                  ),
                  child: Text(
                    line,
                    style: AppTypography.caption.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
