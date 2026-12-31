import 'package:flutter/material.dart';

import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_import.dart';
import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_key_list.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

class MiningSetting extends StatefulWidget {
  const MiningSetting({super.key});

  @override
  State<MiningSetting> createState() => _MiningSettingState();
}

class _MiningSettingState extends State<MiningSetting> {
  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_94),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: AppButton(
            label: S.of(context).g_mining_key_82,
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const MiningImport()));
            },
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: AppCard(
            padding: EdgeInsets.all(AppSpacing.space8),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const MiningKeyList())),
            child: Row(
              children: [
                Icon(Icons.key_outlined, size: 22, color: c.textSecondary),
                SizedBox(width: AppSpacing.space6),
                Expanded(
                  child: Text(
                    //"验证者列表",
                    S.of(context).g_mining_key_81,
                    style: AppTypography.body.copyWith(color: c.textPrimary),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: c.textTertiary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
