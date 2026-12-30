import 'package:n42_wallet/core/utils/responsive_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/widgets/login_title.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_finish.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class CreatePassword extends ConsumerStatefulWidget {
  final WalletInfo wInfo;
  final String createMetod; // Create, Import, PrivateKey
  const CreatePassword(this.wInfo, {this.createMetod = "Create", super.key});

  @override
  ConsumerState<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends ConsumerState<CreatePassword> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _uPasswordController = TextEditingController();
  final TextEditingController _uPasswordConfirmController =
      TextEditingController();
  final FocusNode _uPasswordFocusNode = FocusNode();
  final FocusNode _titleFocusNode = FocusNode();
  final FocusNode _uPasswordConfirmFocusNode = FocusNode();
  String titleErrorMessage = "";
  String uPasswordErrorMessage = "";
  String uPasswordConfirmErrorMessage = "";
  bool showPwd1 = true;
  bool showPwd2 = true;

  /// Blocks a second tap from pushing CreateFinish twice (two wallets).
  bool _submitting = false;

  @override
  void initState() {
    widget.wInfo.walletName =
        "Account${ref.read(wapBridgeProvider).walletInfoLsit.length + 1}";
    _titleController.text = widget.wInfo.walletName ?? "";
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _uPasswordController.dispose();
    _uPasswordConfirmController.dispose();
    _titleFocusNode.dispose();
    _uPasswordFocusNode.dispose();
    _uPasswordConfirmFocusNode.dispose();
    super.dispose();
  }

  Widget _stepIndicator() {
    return Container(
      height: AppSpacing.space2,
      width: AppTouch.target,
      decoration: BoxDecoration(
        borderRadius: AppRadius.brSm,
        color: AppColorTokens.of(context).brand,
      ),
    );
  }

  Widget _stepGap() => SizedBox(width: AppSpacing.space4);

  TextStyle _hintStyle() => AppTypography.body.copyWith(
    color: AppColorTokens.resolve(context, AppThemeKeys.hintTextColor.name),
  );

  Widget _buildPasswordToggle(bool obscure) {
    return Semantics(
      button: true,
      label: obscure
          ? S.of(context).g_a11y_show_password
          : S.of(context).g_a11y_hide_password,
      child: Container(
        width: AppSpacing.space12,
        height: AppSpacing.space12,
        alignment: Alignment.center,
        child: Image.asset(
          'assets/login/${obscure ? "icon_denglu_yincang" : "icon_denglu_xianshi"}.png',
          width: AppSpacing.space8,
          color: AppColorTokens.of(context).brand,
        ),
      ),
    );
  }

  Widget _buildFieldContainer({
    required Widget child,
    double bottomMargin = 20,
  }) {
    return Container(
      constraints: BoxConstraints(minHeight: 54.0),
      margin: EdgeInsets.only(
        top: AppSpacing.space2,
        bottom: (bottomMargin) * 0.5,
      ),
      width: double.infinity,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final int stepCount = widget.createMetod == "Create" ? 4 : 2;
    final List<Widget> titleChild = [];
    for (int i = 0; i < stepCount; i++) {
      if (i > 0) titleChild.add(_stepGap());
      titleChild.add(_stepIndicator());
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColorTokens.of(context).bgBase,
        title: Container(
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: titleChild,
          ),
        ),
        actions: [SizedBox(width: 65.0)],
        leadingWidth: 65.0,
      ),
      body: ResponsiveContainer(
        child: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.all(AppSpacing.space8),
                        alignment: Alignment.center,
                        child: Text(
                          S.of(context).g_key_wallet_c47,
                          style: AppTypography.titleLg.copyWith(
                            color: AppColorTokens.of(context).textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      LoginTitle(
                        title: S.of(context).g_key_wallet_c48,
                        color: AppColorTokens.of(context).textSecondary,
                        must: true,
                      ),
                      _buildFieldContainer(
                        child: AppTextField(
                          variant: AppTextFieldVariant.filled,
                          onEditingComplete: () {
                            FocusScope.of(context)
                                .requestFocus(_uPasswordFocusNode);
                          },
                          height: 54.0,
                          maxLength: AppConfig.walletNameMaxLength,
                          controller: _titleController,
                          focusNode: _titleFocusNode,
                          hint: S.of(context).g_key_wallet_c34,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          errorMessage: titleErrorMessage,
                          hintStyle: _hintStyle(),
                        ),
                      ),
                      LoginTitle(
                        title: S.of(context).login_password,
                        color: AppColorTokens.of(context).textSecondary,
                        must: true,
                      ),
                      _buildFieldContainer(
                        child: AppTextField(
                          variant: AppTextFieldVariant.filled,
                          onEditingComplete: () {
                            FocusScope.of(context)
                                .requestFocus(_uPasswordConfirmFocusNode);
                          },
                          height: 54.0,
                          controller: _uPasswordController,
                          focusNode: _uPasswordFocusNode,
                          hint: S.of(context).rest_Choose_password,
                          keyboardType: TextInputType.visiblePassword,
                          textInputAction: TextInputAction.next,
                          errorMessage: uPasswordErrorMessage,
                          hintStyle: _hintStyle(),
                          obscure: showPwd1,
                          actions: [
                            AppFieldAction(
                              child: _buildPasswordToggle(showPwd1),
                              onTap: () {
                                setState(() {
                                  showPwd1 = !showPwd1;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      LoginTitle(
                        title: S.of(context).rest_Confirm_password,
                        color: AppColorTokens.of(context).textSecondary,
                        must: true,
                      ),
                      _buildFieldContainer(
                        bottomMargin: 0,
                        child: AppTextField(
                          variant: AppTextFieldVariant.filled,
                          onEditingComplete: () {
                            FocusScope.of(context).unfocus();
                          },
                          height: 54.0,
                          controller: _uPasswordConfirmController,
                          focusNode: _uPasswordConfirmFocusNode,
                          hint: S.of(context).repeatPassword,
                          keyboardType: TextInputType.visiblePassword,
                          textInputAction: TextInputAction.done,
                          errorMessage: uPasswordConfirmErrorMessage,
                          hintStyle: _hintStyle(),
                          obscure: showPwd2,
                          actions: [
                            AppFieldAction(
                              child: _buildPasswordToggle(showPwd2),
                              onTap: () {
                                setState(() {
                                  showPwd2 = !showPwd2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      // Room for the bottom bar: 48pt button + padding.
                      SizedBox(
                        height:
                            kMinInteractiveDimension + AppSpacing.space8 * 2,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    const Divider(height: 1, indent: 0, endIndent: 0),
                    Container(
                      padding: EdgeInsets.all(AppSpacing.space8),
                      width: double.infinity,
                      color: AppColorTokens.of(context).bgBase,
                      child: AppButton(
                        label: S.of(context).g_key_115,
                        onPressed: () async {
                          if (_submitting) return;
                          final wName = _titleController.text.trim();
                          final password = _uPasswordController.text.trim();
                          final rPassword = _uPasswordConfirmController.text
                              .trim();

                          String titleErr = "", pwdErr = "", confirmErr = "";
                          if (wName.isEmpty) {
                            titleErr = S.of(context).g_key_wallet_c34;
                          } else if (password.isEmpty) {
                            pwdErr = S.of(context).g_key_21;
                          } else if (!Regular().isPassword(password)) {
                            pwdErr = S.of(context).rest_Choose_password;
                          } else if (rPassword.isEmpty) {
                            confirmErr = S.of(context).g_key_21;
                          } else if (password != rPassword) {
                            confirmErr = S.of(context).g_key_25;
                          }

                          titleErrorMessage = titleErr;
                          uPasswordErrorMessage = pwdErr;
                          uPasswordConfirmErrorMessage = confirmErr;

                          final firstError = [
                            titleErr,
                            pwdErr,
                            confirmErr,
                          ].firstWhere((e) => e.isNotEmpty, orElse: () => "");
                          if (firstError.isNotEmpty) {
                            ToastUtils.show(firstError);
                            setState(() {});
                            return;
                          }

                          widget.wInfo.password = password;
                          widget.wInfo.walletName = wName;
                          _submitting = true;
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CreateFinish(
                                wInfo: widget.wInfo,
                                createMetod: widget.createMetod,
                              ),
                            ),
                          );
                          if (mounted) _submitting = false;
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
