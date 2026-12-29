import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

/// Chat-only invite sheet: shows the user's Matrix ID + QR code so friends can
/// add them directly, instead of silently routing to the chat message home.
class ChatInviteSheet extends StatelessWidget {
  final String? displayName;
  final String? displayAvatar;
  final String chatUserId;

  const ChatInviteSheet({
    super.key,
    this.displayName,
    this.displayAvatar,
    required this.chatUserId,
  });

  String get _inviteLink => chatUserId.isNotEmpty
      ? 'https://matrix.to/#/${Uri.encodeComponent(chatUserId)}'
      : '';

  Future<void> _copy(BuildContext context) async {
    if (chatUserId.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: chatUserId));
    if (!context.mounted) return;
    ToastUtils.showSuccess(S.of(context).g_key_loyalty_copy);
  }

  Future<void> _share(BuildContext context) async {
    final link = _inviteLink;
    if (link.isEmpty) return;
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: '${S.of(context).g_home_key9}: $link',
          subject: S.of(context).g_home_key9,
        ),
      );
    } catch (err) {
      AppLogger.w('ChatInviteSheet', 'share failed: $err');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final hasAvatar = displayAvatar != null && displayAvatar!.trim().isNotEmpty;

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.g_home_key9,
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            s.g_drawer_chat_invite_hint,
            style: AppTypography.caption.copyWith(color: c.textSubtitle),
          ),
          SizedBox(height: AppSpacing.space6),
          AppCard(
            child: Column(
              children: [
                if (hasAvatar)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.space8),
                    child: ImageNetWork(
                      imageUrl: displayAvatar!,
                      width: 48,
                      height: 48,
                    ),
                  ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  displayName ?? '-',
                  style: AppTypography.bodyStrong.copyWith(
                    color: c.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  s.g_drawer_chat_id,
                  style: AppTypography.captionSm.copyWith(
                    color: c.textSubtitle,
                  ),
                ),
                Text(
                  chatUserId,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTypography.caption.copyWith(color: c.textPrimary),
                ),
                if (_inviteLink.isNotEmpty) ...[
                  SizedBox(height: AppSpacing.space4),
                  Container(
                    padding: EdgeInsets.all(AppSpacing.space4),
                    decoration: BoxDecoration(
                      // QR scanners require a light background in both themes.
                      color: const Color(0xFFFFFFFF),
                      borderRadius: AppRadius.brMd,
                    ),
                    child: QrImageView(
                      data: _inviteLink,
                      size: 140,
                      backgroundColor: const Color(0xFFFFFFFF),
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: AppSpacing.space6),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: s.g_key_119,
                  variant: AppButtonVariant.secondary,
                  expand: false,
                  onPressed: chatUserId.isEmpty ? null : () => _copy(context),
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: AppButton(
                  label: s.g_share_v2_key_5,
                  expand: false,
                  onPressed: _inviteLink.isEmpty ? null : () => _share(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
