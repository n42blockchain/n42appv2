import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/edit_wallet_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';

class EditWallet extends ConsumerStatefulWidget {
  final WalletInfo walletInfo;
  final int walletIndex;
  const EditWallet({
    required this.walletInfo,
    required this.walletIndex,
    super.key,
  });

  @override
  ConsumerState<EditWallet> createState() => _EditWalletState();
}

class _EditWalletState extends ConsumerState<EditWallet> {
  final _controller = TextEditingController();
  final _tagController = TextEditingController();
  late List<String> _tags;

  static const _presetTags = [
    'Trading',
    'HODL',
    'DeFi',
    'NFT',
    'Airdrop',
    'Test',
  ];

  @override
  void initState() {
    super.initState();
    _controller.text = widget.walletInfo.walletName ?? "";
    _tags = List<String>.from(widget.walletInfo.tags);
  }

  @override
  void dispose() {
    _controller.dispose();
    _tagController.dispose();
    super.dispose();
  }

  void _addTag(String tag) {
    final trimmed = tag.trim();
    if (trimmed.isEmpty || _tags.contains(trimmed) || _tags.length >= 5) return;
    setState(() => _tags.add(trimmed));
    _tagController.clear();
  }

  void _removeTag(String tag) {
    setState(() => _tags.remove(tag));
  }

  Future<void> _save() async {
    widget.walletInfo.walletName = resolveEditedWalletName(
      input: _controller.text,
      existingName: widget.walletInfo.walletName ?? '',
      walletIndex: widget.walletIndex,
    );
    widget.walletInfo.tags = _tags;
    await ref
        .read(wapBridgeProvider)
        .saveWalletInfo(widget.walletInfo, widget.walletIndex);
    if (!mounted) return;
    Navigator.of(context).pop(widget.walletInfo);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final canAdd = _tags.length < 5;
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_wallet_edit),
      actions: [AppButton(label: s.g_key_115, onPressed: _save)],
      children: [
        WalletFormField(
          label: s.g_key_wallet_c48,
          controller: _controller,
          autofocus: true,
          maxLength: AppConfig.walletNameMaxLength,
        ),
        SizedBox(height: AppSpacing.space12),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space4,
          ),
          child: Text(
            '${s.g_ui_tags} (${_tags.length}/5)',
            style: AppTypography.bodySm.copyWith(color: c.textSecondary),
          ),
        ),
        Wrap(
          spacing: AppSpacing.space4,
          children: [
            for (final tag in _tags)
              InputChip(
                label: Text(tag),
                labelStyle: AppTypography.bodySm.copyWith(color: c.brandOnTint),
                deleteIcon: const Icon(Icons.close, size: 18),
                deleteIconColor: c.brandOnTint,
                onDeleted: () => _removeTag(tag),
                backgroundColor: c.brandSubtle,
                side: BorderSide.none,
                shape: const StadiumBorder(),
              ),
            for (final tag in _presetTags.where((t) => !_tags.contains(t)))
              ActionChip(
                label: Text('+ $tag'),
                labelStyle: AppTypography.bodySm.copyWith(
                  color: canAdd ? c.textPrimary : c.disabledText,
                ),
                onPressed: canAdd ? () => _addTag(tag) : null,
                backgroundColor: c.disabledBg,
                side: BorderSide.none,
                shape: const StadiumBorder(),
              ),
          ],
        ),
        if (canAdd) ...[
          SizedBox(height: AppSpacing.space4),
          Row(
            spacing: AppSpacing.space4,
            children: [
              Expanded(
                child: WalletFormField(
                  controller: _tagController,
                  hint: s.g_ui_custom_tag,
                  onEditingComplete: () => _addTag(_tagController.text),
                ),
              ),
              AppButton(
                label: s.g_key_token_discovery_add,
                variant: AppButtonVariant.text,
                expand: false,
                onPressed: () => _addTag(_tagController.text),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
