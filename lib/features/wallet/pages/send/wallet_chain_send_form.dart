import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_resolve_status.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form_widgets.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_ens.dart';
import 'package:n42_wallet/features/wallet/services/ens_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

// ── Shared helpers ───────────────────────────────────────────────────────────

EdgeInsets _sectionMargin() => EdgeInsets.all(AppSpacing.space8);

TextStyle _labelStyle(BuildContext context) =>
    AppTypography.body.copyWith(color: AppColorTokens.of(context).textPrimary);

// ── SendToWidget ─────────────────────────────────────────────────────────────

class SendToWidget extends StatelessWidget {
  const SendToWidget({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.nextFocusNode,
    required this.toErrorMessage,
    required this.ensStatus,
    required this.ensResult,
    required this.onAddressValidate,
    required this.onSearchTap,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;
  final String toErrorMessage;
  final EnsResolveStatus ensStatus;
  final EnsResolutionResult? ensResult;
  final VoidCallback onSearchTap;
  final Future<void> Function(String address) onAddressValidate;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: _sectionMargin(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_wallet_receiver_address,
            style: _labelStyle(context),
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            controller: controller,
            focusNode: focusNode,
            hint: S.of(context).g_key_155,
            hintStyle: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textTertiary,
            ),
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(nextFocusNode);
              onAddressValidate(controller.text.trim());
            },
            maxLines: 3,
            minHeight: 96.0,
            errorMessage: toErrorMessage,
            actions: [
              SendFormActions.addressBook(context: context, onTap: onSearchTap),
            ],
          ),
          EnsStatusBanner(status: ensStatus, result: ensResult),
        ],
      ),
    );
  }
}

class SendNoteWidget extends StatelessWidget {
  const SendNoteWidget({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.nextFocusNode,
    required this.noteErrorMessage,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;
  final String noteErrorMessage;
  final void Function(String value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: _sectionMargin(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).g_key_wallet_k58, style: _labelStyle(context)),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            controller: controller,
            focusNode: focusNode,
            hint: S.of(context).nicknameMessage(100),
            errorMessage: noteErrorMessage,
            suffix: Text(
              '${controller.text.length}/100',
              style: AppTypography.captionSm.copyWith(
                color: AppColorTokens.of(context).textTertiary,
              ),
            ),
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(nextFocusNode);
            },
            onChanged: onChanged,
            maxLines: 2,
            minHeight: 56.0,
          ),
        ],
      ),
    );
  }
}

class SendAmountWidget extends StatelessWidget {
  const SendAmountWidget({
    super.key,
    required this.coinModel,
    required this.controller,
    required this.focusNode,
    required this.nextFocusNode,
    required this.amountErrorMessage,
    required this.onChanged,
    required this.onEditingComplete,
    required this.onMaxTap,
    this.isAmountLocked = false,
  });

  final CoinModel coinModel;
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;
  final String amountErrorMessage;
  final void Function(String value) onChanged;
  final VoidCallback onEditingComplete;
  final VoidCallback onMaxTap;
  final bool isAmountLocked;

  @override
  Widget build(BuildContext context) {
    return SendAmountField(
      coinModel: coinModel,
      controller: controller,
      focusNode: focusNode,
      nextFocusNode: nextFocusNode,
      amountErrorMessage: amountErrorMessage,
      onChanged: onChanged,
      onEditingComplete: onEditingComplete,
      onMaxTap: onMaxTap,
      readOnly: isAmountLocked,
      locked: isAmountLocked,
    );
  }
}
