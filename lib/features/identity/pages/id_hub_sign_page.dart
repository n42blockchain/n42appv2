import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/identity/api/id_hub_api.dart';
import 'package:n42_wallet/features/identity/models/id_hub_models.dart';
import 'package:n42_wallet/features/identity/services/id_hub_bind_signer.dart';
import 'package:n42_wallet/features/identity/services/id_hub_error_message.dart';
import 'package:n42_wallet/features/wallet/n42_wallet_bridge.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

enum _Stage { loading, ready, signing, success, error }

/// Confirmation + signing page for a scanned `n42id://bind|auth` QR.
///
/// Security model (mirrors [IdHubBindSigner]): the hub host is re-checked
/// against the allowlist here, and the message to sign is fetched from the hub
/// (`prepare`) - never taken from the QR. The user sees the decoded request
/// (action, address, hub domain) before the wallet signs.
class IdHubSignPage extends StatefulWidget {
  final String sessionId;
  final String hubUrl;
  final bool isLogin;

  const IdHubSignPage({
    super.key,
    required this.sessionId,
    required this.hubUrl,
    this.isLogin = false,
  });

  @override
  State<IdHubSignPage> createState() => _IdHubSignPageState();
}

class _IdHubSignPageState extends State<IdHubSignPage> {
  final _bridge = N42WalletBridge();
  IdHubApi? _api;
  IdHubChallenge? _challenge;
  String? _address;
  String _message = '';
  String _error = '';
  _Stage _stage = _Stage.loading;

  String get _hubHost => Uri.tryParse(widget.hubUrl)?.host ?? widget.hubUrl;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_stage != _Stage.loading) setState(() => _stage = _Stage.loading);
    // Anti-phishing: refuse a hub that is not on the allowlist.
    if (!IdHubBindSigner.isHubAllowed(widget.hubUrl)) {
      _fail(S.current.g_ui3_idhub_untrusted_server);
      return;
    }
    final address = _bridge.walletAddress;
    if (address == null || address.isEmpty) {
      _fail(S.current.g_ui3_idhub_unlock_wallet);
      return;
    }
    try {
      final api = IdHubApi(baseUrl: widget.hubUrl);
      final session = await api.getBindSession(widget.sessionId);
      if (session.status != 'pending') {
        _fail(idHubRequestExpiredMessage);
        return;
      }
      // The displayed action must come from the authenticated session, not the
      // attacker-controlled QR host: reject a bind/auth label mismatch so a QR
      // cannot present a wallet-binding as a mere sign-in (or vice versa).
      final expectedType = widget.isLogin ? 'login' : 'wallet-binding';
      if (session.type != expectedType) {
        _fail(S.current.g_ui3_idhub_type_mismatch);
        return;
      }
      // Fetch the exact message to sign from the hub (never from the QR).
      final challenge = await api.prepareBindSession(
        sessionId: widget.sessionId,
        address: address,
      );
      if (!mounted) return;
      setState(() {
        _api = api;
        _address = address;
        _challenge = challenge;
        _message = challenge.message;
        _stage = _Stage.ready;
      });
    } on IdHubException catch (e) {
      _fail(idHubUserFacingError(e));
    } catch (e) {
      AppLogger.w('IdHubSignPage', 'load error: $e');
      _fail(S.current.g_ui3_idhub_load_failed);
    }
  }

  Future<void> _confirm() async {
    final api = _api;
    final challenge = _challenge;
    if (api == null || challenge == null) return;
    // The active wallet may have switched since load; the signature must come
    // from the address the hub bound the challenge to.
    final current = _bridge.walletAddress;
    if (current == null ||
        current.toLowerCase() != (_address ?? '').toLowerCase()) {
      _fail(S.current.g_ui3_idhub_wallet_changed);
      return;
    }
    setState(() => _stage = _Stage.signing);
    try {
      // Runs through the wallet's existing unlock/biometric gate.
      final signature = await _bridge.signMessage(challenge.message);
      if (signature == null || signature.isEmpty) {
        if (!mounted) return;
        setState(() => _stage = _Stage.ready);
        return;
      }
      await api.completeBindSession(
        sessionId: widget.sessionId,
        challengeId: challenge.challengeId,
        signature: signature,
      );
      if (!mounted) return;
      setState(() => _stage = _Stage.success);
    } on IdHubException catch (e) {
      _fail(idHubUserFacingError(e));
    } catch (e) {
      AppLogger.w('IdHubSignPage', 'sign error: $e');
      _fail(S.current.g_ui3_idhub_sign_failed);
    }
  }

  void _fail(String message) {
    if (!mounted) return;
    setState(() {
      _error = message;
      _stage = _Stage.error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return Scaffold(
      appBar: AppBarWidget(
        text: widget.isLogin
            ? S.of(context).g_ui3_idhub_login_request
            : S.of(context).g_ui3_idhub_bind_wallet_title,
      ),
      body: SafeArea(child: _buildBody(colors)),
      bottomNavigationBar: switch (_stage) {
        _Stage.ready || _Stage.signing => _buildActions(),
        _ => null,
      },
    );
  }

  Widget _buildBody(AppColorTokens colors) {
    final s = S.of(context);
    return switch (_stage) {
      _Stage.loading => _buildSkeleton(colors),
      _Stage.error => AppEmptyState(
        icon: Icons.error_outline,
        title: _error,
        // An untrusted server stays blocked; anything else runs all checks
        // again from the start.
        action: IdHubBindSigner.isHubAllowed(widget.hubUrl)
            ? AppButton(label: s.g_key_retry, expand: false, onPressed: _load)
            : null,
      ),
      _Stage.success => Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.space12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: colors.success, size: 48),
              SizedBox(height: AppSpacing.space8),
              Text(
                widget.isLogin ? s.g_ui3_idhub_approved : s.g_ui3_idhub_bound,
                textAlign: TextAlign.center,
                style: AppTypography.headline.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
      _Stage.ready || _Stage.signing => _buildDetails(colors),
    };
  }

  /// Server first: it is what tells a real request from a phishing one.
  Widget _buildDetails(AppColorTokens colors) {
    final s = S.of(context);
    return ListView(
      padding: EdgeInsets.all(AppSpacing.space8),
      children: [
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _label(s.g_ui3_idhub_server, colors),
              Text(
                _hubHost,
                style: AppTypography.titleLg.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: AppSpacing.space4),
              Text(
                widget.isLogin
                    ? s.g_ui3_idhub_approve_login_prompt
                    : s.g_ui3_idhub_bind_prompt,
                style: AppTypography.bodySm.copyWith(color: colors.textPrimary),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.space6),
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _label(s.g_ui3_idhub_request, colors),
              _value(
                widget.isLogin
                    ? s.g_ui3_idhub_sign_in
                    : s.g_ui3_idhub_bind_wallet,
                colors,
              ),
              SizedBox(height: AppSpacing.space8),
              _label(s.g_key_6, colors),
              _value(_address ?? '—', colors),
              SizedBox(height: AppSpacing.space8),
              _label(s.g_ui_message, colors),
              _value(_message, colors),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActions() {
    final s = S.of(context);
    final signing = _stage == _Stage.signing;
    return SafeArea(
      minimum: EdgeInsets.all(AppSpacing.space8),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: s.g_key_79,
              variant: AppButtonVariant.secondary,
              onPressed: signing
                  ? null
                  : () => Navigator.of(context).maybePop(),
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: AppButton(
              label: widget.isLogin ? s.g_key_aa_approve : s.g_ui3_idhub_bind,
              loading: signing,
              onPressed: signing ? null : _confirm,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeleton(AppColorTokens colors) {
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      decoration: BoxDecoration(
        color: colors.disabledBg,
        borderRadius: AppRadius.brSm,
      ),
    );
    return Semantics(
      label: S.of(context).g_key_106,
      child: ListView(
        padding: EdgeInsets.all(AppSpacing.space8),
        children: [
          for (final widths in const [
            [60.0, 180.0],
            [60.0, 120.0, 280.0, 240.0],
          ]) ...[
            AppCard(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [for (final width in widths) bar(width, 14)],
              ),
            ),
            SizedBox(height: AppSpacing.space6),
          ],
        ],
      ),
    );
  }

  Widget _label(String text, AppColorTokens colors) => Padding(
    padding: EdgeInsets.only(bottom: AppSpacing.space2),
    child: Text(
      text,
      style: AppTypography.footnote.copyWith(color: colors.textSecondary),
    ),
  );

  Widget _value(String text, AppColorTokens colors) => Text(
    text,
    style: AppTypography.bodySm.copyWith(color: colors.textPrimary),
  );
}
