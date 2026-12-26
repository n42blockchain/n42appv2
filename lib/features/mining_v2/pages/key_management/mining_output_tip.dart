import 'package:flutter/material.dart';

import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_output_pk.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

class MiningOutputTip extends StatelessWidget {
  final Map<String, dynamic>? value;
  const MiningOutputTip({this.value, super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (context.mounted) {
          Navigator.of(context).pop(false);
        }
      },
      child: Scaffold(
        appBar: AppBarWidget(text: S.of(context).g_mining_key_89),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield_outlined, size: 40, color: c.warning),
                SizedBox(height: AppSpacing.space8),
                Text(
                  S.of(context).g_mining_key_90,
                  style: AppTypography.titleLg.copyWith(color: c.textPrimary),
                ),
                SizedBox(height: AppSpacing.space12),
                AppCard(
                  padding: EdgeInsets.all(AppSpacing.space8),
                  child: Column(
                    children: [
                      _buildTipItem(
                        context,
                        Icons.key,
                        S.of(context).g_mining_key_91,
                      ),
                      SizedBox(height: AppSpacing.space8),
                      _buildTipItem(
                        context,
                        Icons.folder_special_outlined,
                        S.of(context).g_mining_key_92,
                      ),
                      SizedBox(height: AppSpacing.space8),
                      _buildTipItem(
                        context,
                        Icons.no_photography_outlined,
                        S.of(context).g_mining_key_93,
                      ),
                      SizedBox(height: AppSpacing.space8),
                      _buildTipItem(
                        context,
                        Icons.warning_amber_rounded,
                        S.of(context).g_mining_key_94,
                        color: c.danger,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Container(
            margin: EdgeInsets.all(AppSpacing.space8),
            child: AppButton(
              label: S.of(context).g_mining_key_95,
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MiningOutputPk(value: value),
                  ),
                );
                if (context.mounted) {
                  Navigator.of(context).pop(result);
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTipItem(
    BuildContext context,
    IconData icon,
    String text, {
    Color? color,
  }) {
    final c = AppColorTokens.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: color ?? c.textSecondary),
        SizedBox(width: AppSpacing.space6),
        Expanded(
          child: Text(
            text,
            style: AppTypography.bodySm.copyWith(color: c.textPrimary),
          ),
        ),
      ],
    );
  }
}
