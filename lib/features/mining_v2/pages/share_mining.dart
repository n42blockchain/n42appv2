import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

import 'package:share_plus/share_plus.dart';

class ShareMining extends StatefulWidget {
  final int fromType;
  final int? astValue;
  final String? groupName;
  final String? groupId;

  const ShareMining({
    super.key,
    this.fromType = 0,
    this.astValue,
    this.groupName,
    this.groupId,
  });

  @override
  State<ShareMining> createState() => _ShareMiningState();
}

class _ShareMiningState extends State<ShareMining>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  String _generateTipsContent() {
    if (widget.fromType == 0 || widget.fromType == 1) {
      return S.of(context).g_mining_key60;
    }
    final topS = switch (widget.astValue) {
      50 => S.of(context).g_mining_key_67,
      100 => S.of(context).g_mining_key_66,
      _ => S.of(context).g_mining_key_68,
    };
    return S.of(context).g_mining_key63(topS);
  }

  String generateShareText() {
    if (widget.fromType == 0 || widget.fromType == 1) {
      final shareUrl =
          "${AppConfig.apiUrl['n42Browser']}?type=group_mining&id=${widget.groupId}";
      return "${S.of(context).g_mining_key73(widget.groupName ?? '')} $shareUrl";
    }
    final shareUrl = "${AppConfig.apiUrl['n42Browser']}?type=full_node";
    return "${S.of(context).g_mining_key74} $shareUrl";
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: c.bgBase,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppSpacing.space12),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        children: [
                          ScaleTransition(
                            scale: _scaleAnimation,
                            child: Container(
                              width: 100.0,
                              height: 100.0,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: c.brandSubtle,
                                shape: BoxShape.circle,
                              ),
                              child: Image.asset(
                                "assets/mining/medal_star.png",
                                width: 56.0,
                                color: c.brand,
                              ),
                            ),
                          ),
                          SizedBox(height: AppSpacing.space12),
                          Text(
                            "Congratulations!",
                            textAlign: TextAlign.center,
                            style: AppTypography.displayLg.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.space6),
                          Text(
                            _generateTipsContent(),
                            textAlign: TextAlign.center,
                            style: AppTypography.body.copyWith(
                              color: c.textSecondary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.space12),
                          AppButton(
                            label: S.of(context).g_mining_key61,
                            icon: Icons.share_outlined,
                            variant: AppButtonVariant.text,
                            expand: false,
                            onPressed: () {
                              SharePlus.instance.share(
                                ShareParams(
                                  text: generateShareText(),
                                  subject: AppConfig.apiUrl['n42Browser'],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(AppSpacing.space8),
                child: AppButton(
                  label: S.of(context).g_mining_key62,
                  onPressed: () {
                    eventBus.fire(
                      EventPublic(EventPublicType.refreshMiningData),
                    );
                    eventBus.fire(
                      EventPublic(EventPublicType.selectMiningplansPop),
                    );
                    Navigator.pop(context, true);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
