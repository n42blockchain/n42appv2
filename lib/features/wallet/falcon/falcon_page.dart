import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:web3dart/web3dart.dart' show bytesToHex, keccak256;

import 'falcon_crypto.dart';
import 'falcon_network.dart';
import 'falcon_transaction.dart';
import 'falcon_vault.dart';

/// Independent, offline Falcon account. Never routes a PQ signature through EVM.
class FalconPage extends StatefulWidget {
  const FalconPage({
    super.key,
    required this.walletScope,
    required this.isOwnerCurrent,
    this.vaultFactory,
  });
  final String walletScope;
  final FalconVault Function(String scope)? vaultFactory;
  final bool Function() isOwnerCurrent;
  @override
  State<FalconPage> createState() => _FalconPageState();
}

class _FalconPageState extends State<FalconPage> {
  FalconVault? vault;
  Uint8List? publicKey;
  String? status;
  bool statusOk = false;
  bool libraryUnavailable = false;
  bool busy = false;
  final fields = <String, TextEditingController>{
    for (final entry in {
      'rpc': 'https://rpc.n42.world',
      'chainId': '94',
      'recipient': '',
      'valueWei': '',
      'nonce': '',
      'gas': '21000',
      'tipCap': '',
      'feeCap': '',
      'backupPassword': '',
      'backupBlob': '',
    }.entries)
      entry.key: TextEditingController(text: entry.value),
  };
  String? output;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      vault =
          widget.vaultFactory?.call(widget.walletScope) ??
          FalconVault(FalconCrypto.mobile(), widget.walletScope);
      final key = await vault!.publicKey();
      if (mounted && widget.isOwnerCurrent()) {
        setState(() => publicKey = key);
      }
    } catch (_) {
      // Localized at build time: this can run before initState completes.
      if (mounted) setState(() => libraryUnavailable = true);
    }
  }

  @override
  void dispose() {
    for (final c in fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> run(Future<void> Function() work) async {
    if (busy || vault == null || !widget.isOwnerCurrent()) return;
    setState(() {
      busy = true;
      status = null;
      statusOk = false;
      libraryUnavailable = false;
      output = null;
    });
    try {
      // OS device credentials or biometrics, even if the normal wallet disables it.
      final allowed = await LocalAuthentication().authenticate(
        localizedReason: S.of(context).g_ui3_falcon_auth_reason,
        biometricOnly: false,
      );
      if (!allowed || !mounted || !widget.isOwnerCurrent()) return;
      await work();
    } catch (error) {
      if (mounted && widget.isOwnerCurrent()) {
        if (error is FalconNetworkNotEnabled) {
          setState(
            () => status = S.of(context).g_ui3_falcon_network_not_enabled,
          );
          return;
        }
        if (error is FalconSubmissionPending) {
          setState(
            () => status = S.of(context).g_ui3_falcon_query_previous_first,
          );
          return;
        }
        setState(() => status = S.of(context).g_ui3_falcon_operation_failed);
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> sign({bool send = false, bool recover = false}) async {
    final key = publicKey;
    if (key == null) return;
    BigInt number(String name) {
      final s = fields[name]!.text;
      if (!RegExp(r'^[0-9]{1,78}$').hasMatch(s)) {
        throw FormatException('Invalid integer');
      }
      return BigInt.parse(s);
    }

    if (recover) {
      final network = FalconNetwork.endpoint(fields['rpc']!.text);
      final sender = bytesToHex(keccak256(key).sublist(12), include0x: true);
      final state = await network.reconcileAccount(number('chainId'), sender);
      if (mounted && widget.isOwnerCurrent()) {
        setState(() => output = state);
      }
      return;
    }
    final tx = FalconTransaction(
      chainId: number('chainId'),
      nonce: number('nonce'),
      recipient: fields['recipient']!.text,
      value: number('valueWei'),
      gas: number('gas'),
      tipCap: number('tipCap'),
      feeCap: number('feeCap'),
      publicKey: key,
    );
    final network = send ? FalconNetwork.endpoint(fields['rpc']!.text) : null;
    if (send) {
      if (!await vault!.backupVerified()) {
        throw StateError('Verify the encrypted backup first');
      }
      await network!.validate(tx);
    }
    if (!mounted || !widget.isOwnerCurrent()) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          send
              ? S.of(ctx).g_ui3_falcon_confirm_transaction
              : S.of(ctx).g_ui3_falcon_confirm_offline_signature,
        ),
        content: SingleChildScrollView(
          child: SelectableText(
            const JsonEncoder.withIndent(
              '  ',
            ).convert({...tx.review(), if (send) 'rpc': fields['rpc']!.text}),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(S.of(ctx).g_key_79),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              send
                  ? S.of(ctx).g_ui3_falcon_sign_and_send
                  : S.of(ctx).g_key_msgsign_btn,
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted || !widget.isOwnerCurrent()) return;
    if (send) {
      await network!.validate(tx);
    }
    if (!mounted || !widget.isOwnerCurrent()) return;
    final signature = await vault!.sign(tx.digest);
    if (send) {
      if (!mounted || !widget.isOwnerCurrent()) return;
      final hash = await network!.submit(
        tx,
        signature,
        vault!.crypto,
        isOwnerCurrent: widget.isOwnerCurrent,
      );
      if (mounted && widget.isOwnerCurrent()) {
        setState(() => output = hash);
      }
      return;
    }
    if (mounted && widget.isOwnerCurrent()) {
      setState(
        () => output = jsonEncode({
          'format': 'n42-pq-offline-signature-v1',
          ...tx.review(),
          'signature': bytesToHex(signature, include0x: true),
          'rawTransaction': bytesToHex(
            tx.encodeSigned(signature),
            include0x: true,
          ),
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    if (!widget.isOwnerCurrent()) {
      return Scaffold(
        appBar: AppBarWidget(text: 'Falcon-512'),
        body: AppEmptyState(
          icon: Icons.switch_account_outlined,
          title: s.g_ui3_falcon_owner_changed,
        ),
      );
    }
    return Scaffold(
      appBar: AppBarWidget(text: 'Falcon-512'),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.space8),
          children: [
            SectionNote(
              s.g_ui3_falcon_notice,
              tone: c.warning,
              icon: Icons.warning_amber_rounded,
            ),
            if (libraryUnavailable) ...[
              SizedBox(height: AppSpacing.space6),
              SectionNote(
                s.g_ui3_falcon_library_unavailable,
                tone: c.danger,
                icon: Icons.error_outline,
              ),
            ],
            if (status != null) ...[
              SizedBox(height: AppSpacing.space6),
              SectionNote(
                status!,
                tone: statusOk ? c.success : c.danger,
                icon: statusOk
                    ? Icons.check_circle_outline
                    : Icons.error_outline,
              ),
            ],
            SizedBox(height: AppSpacing.space12),
            if (publicKey == null)
              ..._buildSetup(s)
            else ...[
              ..._buildAccount(s, c),
              SizedBox(height: AppSpacing.space12),
              ..._buildTransaction(s),
              SizedBox(height: AppSpacing.space12),
              ..._buildBackup(s),
            ],
            if (output != null) ..._buildOutput(s, c),
          ],
        ),
      ),
    );
  }

  Widget get _gap => SizedBox(height: AppSpacing.space6);

  /// Create or restore: the only things possible without a key.
  List<Widget> _buildSetup(S s) => [
    AppButton(
      label: s.g_ui3_falcon_create_account,
      onPressed: busy || vault == null
          ? null
          : () => run(() async {
              await vault!.create();
              final p = await vault!.publicKey();
              if (mounted && widget.isOwnerCurrent()) {
                setState(() => publicKey = p);
              }
            }),
    ),
    SizedBox(height: AppSpacing.space12),
    SectionTitle(s.g_ui3_asset_restore),
    _backupBlobField(s),
    _gap,
    _backupPasswordField(s),
    _gap,
    AppButton(
      label: s.g_ui3_falcon_restore_account,
      variant: AppButtonVariant.secondary,
      onPressed: busy || vault == null
          ? null
          : () => run(() async {
              await vault!.restore(
                fields['backupBlob']!.text,
                fields['backupPassword']!.text,
              );
              final p = await vault!.publicKey();
              if (mounted && widget.isOwnerCurrent()) {
                setState(() => publicKey = p);
              }
            }),
    ),
  ];

  List<Widget> _buildAccount(S s, AppColorTokens c) => [
    AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: SelectableText(
        s.g_ui3_falcon_public_key(bytesToHex(publicKey!, include0x: true)),
        // The key is 1,794 characters long; it scrolls inside the card.
        maxLines: 4,
        style: AppTypography.footnote.copyWith(color: c.textPrimary),
      ),
    ),
  ];

  List<Widget> _buildTransaction(S s) => [
    SectionTitle(s.g_coin_key_1),
    for (final name in [
      'rpc',
      'chainId',
      'recipient',
      'valueWei',
      'nonce',
      'gas',
      'tipCap',
      'feeCap',
    ]) ...[
      AppTextField(
        controller: fields[name],
        label: name,
        keyboardType: name == 'rpc'
            ? TextInputType.url
            : name == 'recipient'
            ? null
            : TextInputType.number,
        enabled: !busy,
      ),
      _gap,
    ],
    AppButton(
      label: s.g_ui3_falcon_review_send,
      onPressed: busy ? null : () => run(() => sign(send: true)),
    ),
    _gap,
    AppButton(
      label: s.g_ui3_falcon_review_sign_offline,
      variant: AppButtonVariant.secondary,
      onPressed: busy ? null : () => run(() => sign()),
    ),
    AppButton(
      label: s.g_ui3_falcon_query_previous,
      variant: AppButtonVariant.text,
      onPressed: busy ? null : () => run(() => sign(recover: true)),
    ),
  ];

  List<Widget> _buildBackup(S s) => [
    SectionTitle(s.g_key_wallet_c38),
    _backupPasswordField(s),
    _gap,
    AppButton(
      label: s.g_ui3_falcon_export_backup,
      variant: AppButtonVariant.secondary,
      onPressed: busy
          ? null
          : () => run(() async {
              final blob = await vault!.backup(fields['backupPassword']!.text);
              if (mounted && widget.isOwnerCurrent()) {
                setState(() => output = blob);
              }
            }),
    ),
    SizedBox(height: AppSpacing.space12),
    _backupBlobField(s),
    _gap,
    AppButton(
      label: s.g_ui3_falcon_verify_backup,
      variant: AppButtonVariant.secondary,
      onPressed: busy
          ? null
          : () => run(() async {
              await vault!.verifyBackup(
                fields['backupBlob']!.text,
                fields['backupPassword']!.text,
              );
              if (mounted && widget.isOwnerCurrent()) {
                setState(() {
                  status = S.of(context).g_ui3_falcon_backup_verified;
                  statusOk = true;
                });
              }
            }),
    ),
  ];

  Widget _backupPasswordField(S s) => AppTextField(
    controller: fields['backupPassword'],
    obscure: true,
    label: s.g_ui3_falcon_backup_password,
    enabled: !busy,
  );

  Widget _backupBlobField(S s) => AppTextField(
    controller: fields['backupBlob'],
    label: s.g_ui3_falcon_backup_to_restore,
    enabled: !busy,
  );

  List<Widget> _buildOutput(S s, AppColorTokens c) => [
    SizedBox(height: AppSpacing.space12),
    AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: SelectableText(
        output!,
        maxLines: 8,
        minLines: 1,
        style: AppTypography.footnote.copyWith(color: c.textPrimary),
      ),
    ),
    _gap,
    AppButton(
      label: s.g_ui3_falcon_copy_result,
      icon: Icons.copy,
      variant: AppButtonVariant.secondary,
      onPressed: () {
        if (busy || !widget.isOwnerCurrent()) return;
        final result = output;
        if (result != null) {
          Clipboard.setData(ClipboardData(text: result));
        }
      },
    ),
  ];
}
