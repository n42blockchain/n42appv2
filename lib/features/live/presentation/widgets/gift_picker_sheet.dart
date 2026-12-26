import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

import 'gift_catalog.dart';
import 'gift_economy.dart';
import 'gift_providers.dart';

/// 礼物面板（底部弹窗，TikTok 式金币计价）。顶部显示我的金币余额 + 充值入口，
/// 每个礼物标注金币单价；选中即按金币扣费并经 Matrix 广播（全房动画 + 主播收益）。
class GiftPickerSheet extends ConsumerStatefulWidget {
  const GiftPickerSheet({super.key, required this.roomId});

  final String roomId;

  static Future<void> show(BuildContext context, {required String roomId}) {
    return showAppSheet<void>(
      context,
      builder: (_) => GiftPickerSheet(roomId: roomId),
    );
  }

  @override
  ConsumerState<GiftPickerSheet> createState() => _GiftPickerSheetState();
}

class _GiftPickerSheetState extends ConsumerState<GiftPickerSheet> {
  /// 发送中禁用整个网格，防止连点触发多笔并发送礼请求（UX 防抖；真正防超额
  /// 的安全边界在 [LiveGiftEconomy] 的确定性重放，见该类文档）。
  bool _sending = false;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final coins = ref.watch(myCoinsProvider(widget.roomId)).asData?.value;
    final economy = ref.read(giftEconomyProvider);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                S.of(context).g_ui3_live_send_gift,
                style: AppTypography.title.copyWith(color: c.textPrimary),
              ),
              const Spacer(),
              // 金币余额 + 充值
              Icon(Icons.monetization_on, color: c.warning, size: 18),
              SizedBox(width: AppSpacing.space2),
              Text(
                '${coins ?? '—'}',
                style: AppTypography.bodyStrong.copyWith(color: c.textPrimary),
              ),
              SizedBox(width: AppSpacing.space4),
              TextButton(
                onPressed: () => economy.recharge(100),
                child: Text(S.of(context).g_ui3_live_top_up),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: AppSpacing.space4,
            crossAxisSpacing: AppSpacing.space4,
            childAspectRatio: 0.78,
            children: [
              for (final g in kLiveGifts)
                _GiftTile(
                  gift: g,
                  onTap: _sending ? null : () => _send(economy, g),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _send(LiveGiftEconomy economy, LiveGift gift) async {
    if (_sending) return;
    setState(() => _sending = true);
    try {
      await economy.sendGift(widget.roomId, gift.id);
      if (mounted) Navigator.of(context).pop();
    } on GiftInsufficientCoins {
      if (!mounted) return;
      setState(() => _sending = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(S.of(context).g_ui3_live_coins_insufficient)),
        );
    } catch (_) {
      if (!mounted) return;
      setState(() => _sending = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(S.of(context).g_ui3_send_failed_retry)),
        );
    }
  }
}

class _GiftTile extends StatelessWidget {
  const _GiftTile({required this.gift, required this.onTap});

  final LiveGift gift;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.brLg,
      // Ink keeps the pressed ripple visible above the tile fill.
      child: Ink(
        decoration: BoxDecoration(
          color: c.bgElevated,
          borderRadius: AppRadius.brLg,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(gift.emoji, style: const TextStyle(fontSize: 28)),
            SizedBox(height: AppSpacing.space2),
            Text(
              liveGiftLabel(S.of(context), gift),
              style: AppTypography.captionSm.copyWith(color: c.textSecondary),
            ),
            SizedBox(height: AppSpacing.space2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.monetization_on, color: c.warning, size: 11),
                SizedBox(width: AppSpacing.space2),
                Text(
                  '${gift.coinPrice}',
                  style: AppTypography.captionSm.copyWith(color: c.textPrimary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
