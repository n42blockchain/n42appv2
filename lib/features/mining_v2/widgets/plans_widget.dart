import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

import 'package:n42_wallet/features/mining_v2/pages/mining_plans_v2.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/features/widgets/button_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

class PlansWidget extends StatelessWidget {
  final VoidCallback? onTap;

  const PlansWidget({this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    String title1 = S.of(context).g_mining_key_6;
    String buttonTitle = S.of(context).g_mining_key_7;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap:
            onTap ??
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MiningPlansV2()),
              );
            },
        borderRadius: AppRadius.brMd,
        // Ink paints the gradient on the Material so the ripple shows.
        child: Ink(
          height: 145.0,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: <Color>[
                AppColorTokens.of(context).brand.withValues(alpha: 0.65),
                AppColorTokens.of(context).brand.withValues(alpha: 0.85),
                AppColorTokens.of(context).brand,
              ],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
            borderRadius: AppRadius.brMd,
          ),
          child: Stack(
            children: [
              Positioned(
                top: AppSpacing.space12,
                bottom: AppSpacing.space4,
                right: AppSpacing.space6,
                child: Image.asset('assets/mining/miningv3_coin.png'),
              ),
              Positioned(
                top: 10.0,
                bottom: AppSpacing.space4,
                left: 10.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 200.0,
                      margin: EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        title1,
                        style: AppTypography.body.copyWith(
                          color: AppColorTokens.resolve(
                            context,
                            AppThemeKeys.mainWhiteColor.name,
                          ),
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Spacer(),
                    SizedBox(
                      //margin: EdgeInsets.only(top: AppSpacing.space4),
                      height: 28.0,
                      child: buttonStyle3(
                        context,
                        null,
                        buttonTitle,
                        AppColorTokens.resolve(
                          context,
                          AppThemeKeys.mainWhiteColor.name,
                        ),
                        AppColorTokens.resolve(
                          context,
                          AppThemeKeys.mainButtonTextColor3.name,
                        ),
                        fontSize: AppTypography.captionSm.fontSize!,
                        borderRadius: 28.0,
                        height: 28.0,
                        paddingV: 6.0,
                        paddingH: AppSpacing.space8,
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
