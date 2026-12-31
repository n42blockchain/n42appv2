import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_display.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class WalletChainInfoBoard extends StatelessWidget {
  final String? address; //地址
  final String? coinType; // 链类型（用于 ENS 解析）
  final String? balanceStr; //token 余额
  final String? balanceDollarStr; //美元余额
  final String? marketValueStr; //市值
  final String? lockAmountStr; //锁定额度
  final GestureTapCallback? xmlLockInfoTap; // xml(ripple)锁定额度详情点击事件
  final GestureTapCallback? sendTap; //交易点击
  final GestureTapCallback? receiveTap; //收款码点击
  final GestureTapCallback? browserTap; //浏览器点击
  const WalletChainInfoBoard({
    required this.address,
    this.coinType,
    required this.balanceStr,
    required this.balanceDollarStr,
    required this.marketValueStr,
    required this.lockAmountStr,
    required this.sendTap,
    required this.receiveTap,
    required this.browserTap,
    required this.xmlLockInfoTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space8,
      ),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EnsAddressDisplay(
              address: address ?? "",
              coinType: coinType ?? 'ETH',
              style: EnsDisplayStyle.compact,
              showAvatar: true,
              showCopy: true,
              fontSize: AppTypography.bodySm.fontSize,
            ),
            SizedBox(height: AppSpacing.space2),
            Text(
              balanceStr ?? "",
              style: AppTypography.titleLg.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
              maxLines: 2,
            ),
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space2),
              child: Text(
                '${S.of(context).g_wallet_coin_unit_price}: ${marketValueStr ?? ""}',
                style: AppTypography.body.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
                maxLines: 2,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space2),
              child: Text(
                '${S.of(context).g_wallet_coin_total_value}: ${balanceDollarStr ?? ""}',
                style: AppTypography.body.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
                maxLines: 2,
              ),
            ),
            if (xmlLockInfoTap != null)
              Padding(
                padding: EdgeInsets.only(top: AppSpacing.space2),
                // The whole "Reserved: x XRP" row opens the explanation, not
                // just the 20pt info icon; tooltip names the topic explicitly.
                child: AppTapArea(
                  onTap: xmlLockInfoTap,
                  tooltip: S.of(context).g_key_xml_4,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // No fixed 40-px box: it clipped the 22pt line (and more
                      // at larger text sizes).
                      Flexible(
                        child: Text(
                          '${S.of(context).g_key_xml_0}: ${lockAmountStr ?? ""}',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: AppTypography.body.copyWith(
                            color: AppColorTokens.of(context).textPrimary,
                          ),
                        ),
                      ),
                      SizedBox(width: AppSpacing.space4),
                      Icon(
                        Icons.info_outline,
                        color: AppColorTokens.of(context).brand,
                        size: 20.0,
                      ),
                    ],
                  ),
                ),
              ),
            SizedBox(height: AppSpacing.space8),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: S.of(context).g_key_48,
                    onPressed: sendTap,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: AppButton(
                    label: S.of(context).g_key_33,
                    variant: AppButtonVariant.secondary,
                    onPressed: receiveTap,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: AppButton(
                    label: S.of(context).g_key_196,
                    variant: AppButtonVariant.secondary,
                    onPressed: browserTap,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
