// ignore_for_file: invalid_use_of_protected_member
part of 'wallet_security_verification.dart';

// 安全验证页面 — 共用小组件 + State 构建辅助方法

// ---------------------------------------------------------------------------
// 共用无状态小组件
// ---------------------------------------------------------------------------

/// 节名标签（统一样式）
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
      ),
    );
  }
}

/// 胶囊形次级按钮：the filled style is reserved for the confirm button.
class _PillButton extends StatelessWidget {
  const _PillButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // 44pt hit area around the unchanged pill.
    return AppTapArea(
      onTap: onTap,
      borderRadius: AppRadius.brXl,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.space2,
          horizontal: AppSpacing.space6,
        ),
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).brandSubtle,
          borderRadius: AppRadius.brXl,
        ),
        child: Text(
          label,
          style: AppTypography.subheadline.copyWith(
            color: AppColorTokens.of(context).brandOnTint,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// 统一输入框背景装饰
BoxDecoration _inputBoxDecoration(BuildContext context) {
  return BoxDecoration(
    borderRadius: AppRadius.brLg,
    color: AppColorTokens.of(context).bgSurface,
  );
}

/// 未启用时的「去设置」引导行
class _SetupPromptRow extends StatelessWidget {
  const _SetupPromptRow({
    required this.message,
    required this.buttonLabel,
    required this.onSetup,
  });

  final String message;
  final String buttonLabel;
  final VoidCallback onSetup;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            message,
            style: AppTypography.subheadline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        _PillButton(label: buttonLabel, onTap: onSetup),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// State 构建辅助方法（extension 共享私有成员，part of 同库无保护限制）
// ---------------------------------------------------------------------------

extension _SecurityVerificationBuild on _WalletSecurityVerificationState {
  // 已启用的验证项在前，未启用的引导行在后；each group keeps its order.
  List<Widget> _buildVerificationWidgets() {
    final face = securityMap['face'] == true;
    final gesture = securityMap['gesture'] == true;
    final google = securityMap['google'] == true;
    final sections = [
      (
        showWalletPassword,
        _WalletPasswordSection(
          showPasswordInput: showWalletPassword,
          pwdController: pwdTextEditingController,
          obscure: obscure,
          pwdErrorMessage: pwdErrorMessage,
          onToggleObscure: () => setState(() => obscure = !obscure),
          onSetupPassword: pushEditWallet,
          onEditingComplete: closeKeyboard,
        ),
      ),
      (
        face,
        _FaceSection(
          enabled: face,
          faceCheck: faceCheck,
          faceErrorMessage: faceErrorMessage,
          onVerify: faceVerification,
          onSetup: pushSetting,
        ),
      ),
      (
        gesture,
        _GestureSection(
          enabled: gesture,
          gesturePwd: securityMap['gesturePwd'] as String? ?? '',
          gestureCheck: gestureCheck,
          gestureErrorMessage: gestureErrorMessage,
          onComplete: gestureVerification,
          onSetup: pushSetting,
        ),
      ),
      (
        google,
        _GoogleAuthSection(
          enabled: google,
          verified: googleAuthCheck == 1,
          errorMessage: googleAuthErrorMessage,
          onVerify: googleAuthVerify,
          onSetup: pushSetting,
        ),
      ),
    ];
    return [
      for (final (enabled, section) in sections)
        if (enabled) section,
      for (final (enabled, section) in sections)
        if (!enabled) section,
    ];
  }

  Widget _buildBottomBar(bool anyEnabled) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: S.of(context).g_key_79,
              variant: AppButtonVariant.secondary,
              onPressed: load == Load.loading
                  ? null
                  : () {
                      closeKeyboard();
                      Navigator.pop(context, false);
                    },
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: AppButton(
              label: S.of(context).g_key_78,
              onPressed: (load == Load.finish && anyEnabled)
                  ? _onConfirm
                  : null,
              loading: load == Load.loading,
            ),
          ),
        ],
      ),
    );
  }
}
