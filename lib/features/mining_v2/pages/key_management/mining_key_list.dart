import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_output_tip.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/features/mining/presentation/providers/mining_providers.dart';

class MiningKeyList extends ConsumerStatefulWidget {
  const MiningKeyList({super.key});

  @override
  ConsumerState<MiningKeyList> createState() => _MiningKeyListState();
}

class _MiningKeyListState extends ConsumerState<MiningKeyList> {
  Map<String, dynamic>? miningData;
  List<dynamic> miningList = [];
  List<String> miningKeyList = [];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    getMiningData();
  }

  Future<void> getMiningData() async {
    try {
      final data = await SPUtil().getMiningData();
      if (!mounted) return;
      setState(() {
        miningData = data;
        miningList = data?.values.toList() ?? [];
        miningKeyList = data?.keys.toList() ?? [];
        _loading = false;
        _failed = false;
      });
    } catch (e) {
      AppLogger.w('MiningKeyList', 'could not read the key list: $e');
      if (!mounted) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  void _retry() {
    setState(() => _loading = true);
    getMiningData();
  }

  Future<void> removeKey(int index) async {
    final confirmed = await AppDialog.confirm(
      context,
      title: S.of(context).g_key_113,
      message: S.of(context).g_ui3_delete_validator_key_confirm,
      confirmText: S.of(context).g_key_113,
      danger: true,
    );
    if (!confirmed || !mounted) return;
    miningData!.remove(miningKeyList[index]);
    await SPUtil().setMiningData(miningData!);
    getMiningData();
    if (!mounted) return;
    ref.read(miningBridgeProvider).getMiningData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_mining_key_81),
      body: SafeArea(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    final s = S.of(context);
    if (_loading) return const _KeyListSkeleton();
    if (_failed) {
      return AppEmptyState(
        icon: Icons.error_outline_rounded,
        title: s.g_key_5,
        action: AppButton(label: s.g_key_retry, onPressed: _retry),
      );
    }
    if (miningList.isEmpty) {
      return AppEmptyState(icon: Icons.key_off_outlined, title: s.g_key_132);
    }
    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.space8),
      itemCount: miningList.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space6),
      itemBuilder: _buildKey,
    );
  }

  Widget _buildKey(BuildContext context, int index) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final keyValue = miningList[index] as Map<String, dynamic>;
    final bool isMining = keyValue['isMining'] ?? false;
    final publicKey = keyValue['keypart']['publicKey'];
    return AppCard(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpacing.space8,
        AppSpacing.space6,
        AppSpacing.space2,
        AppSpacing.space6,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppBadge(
                      label: isMining ? s.g_key_193 : s.g_mining_key_102,
                      tone: isMining
                          ? AppBadgeTone.success
                          : AppBadgeTone.warning,
                      dot: true,
                    ),
                    SizedBox(height: AppSpacing.space4),
                    Text(
                      miningKeyList[index],
                      style: AppTypography.bodyStrong.copyWith(
                        color: c.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isMining)
                AppTapArea(
                  tooltip: s.g_key_113,
                  onTap: () => removeKey(index),
                  child: Icon(
                    Icons.delete_forever_outlined,
                    color: c.danger,
                    size: 20.0,
                  ),
                ),
              if (isMining)
                AppTapArea(
                  tooltip: s.g_a11y_export_key,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          MiningOutputTip(value: keyValue['keypart']),
                    ),
                  ),
                  child: Icon(
                    Icons.output_outlined,
                    color: c.brand,
                    size: 20.0,
                  ),
                ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          Row(
            children: [
              Expanded(
                child: Text(
                  'PublicKey:$publicKey',
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ),
              AppTapArea(
                tooltip: s.g_key_119,
                onTap: () {
                  Clipboard.setData(ClipboardData(text: publicKey));
                  ToastUtils.show(S.of(context).copy);
                },
                child: Icon(Icons.copy, color: c.brand, size: 20.0),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Two still cards in the shape of the list.
class _KeyListSkeleton extends StatelessWidget {
  const _KeyListSkeleton();

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    Widget bar(double width) => Container(
      width: width,
      height: 14,
      margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      decoration: BoxDecoration(
        color: c.disabledBg,
        borderRadius: AppRadius.brSm,
      ),
    );
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          for (var i = 0; i < 2; i++) ...[
            AppCard(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [bar(72), bar(double.infinity), bar(200)],
              ),
            ),
            SizedBox(height: AppSpacing.space6),
          ],
        ],
      ),
    );
  }
}
