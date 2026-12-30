// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'hardware_wallet_accounts_page.dart';

/// 未连接状态视图
class _HWNotConnectedView extends StatelessWidget {
  final VoidCallback onGoBack;

  const _HWNotConnectedView({required this.onGoBack});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return SingleChildScrollView(
      child: AppEmptyState(
        icon: Icons.bluetooth_disabled,
        title: s.g_key_hw_not_connected,
        action: AppButton(
          label: s.g_key_hw_go_back,
          expand: false,
          onPressed: onGoBack,
        ),
      ),
    );
  }
}

/// 设备信息卡片
class _HWDeviceInfoCard extends StatelessWidget {
  final HardwareWalletDevice device;

  const _HWDeviceInfoCard({required this.device});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space6,
      ),
      child: SectionGroup(
        children: [
          SectionRow(
            leading: SectionIcon(
              Icons.check_circle_outline,
              tone: AppColorTokens.of(context).success,
            ),
            title: device.name,
            subtitle: S.of(context).g_key_hw_connected,
          ),
        ],
      ),
    );
  }
}

/// 币种选择器
class _HWCoinSelector extends StatelessWidget {
  final List<Map<String, String>> coins;
  final String selectedCoinType;
  final ValueChanged<String> onCoinSelected;

  const _HWCoinSelector({
    required this.coins,
    required this.selectedCoinType,
    required this.onCoinSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: AppTouch.target,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: AppSpacing.pageHorizontal,
            itemCount: coins.length,
            separatorBuilder: (_, _) => SizedBox(width: AppSpacing.space4),
            itemBuilder: (context, index) {
              final symbol = coins[index]['symbol']!;
              return AppFilterChip(
                label: symbol,
                selected: symbol == selectedCoinType,
                onSelected: (_) => onCoinSelected(symbol),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space8,
            AppSpacing.space8,
            0,
          ),
          child: SectionTitle(
            coins.firstWhere((c) => c['symbol'] == selectedCoinType)['name']!,
          ),
        ),
      ],
    );
  }
}

/// 加载中视图
class _HWLoadingView extends StatelessWidget {
  const _HWLoadingView();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final subtitle = AppColorTokens.of(context).textSecondary;

    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.space16),
      child: Column(
        children: [
          const CircularProgressIndicator(),
          SizedBox(height: AppSpacing.space6),
          Text(
            s.g_key_hw_loading_accounts,
            textAlign: TextAlign.center,
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            s.g_key_hw_loading_hint,
            textAlign: TextAlign.center,
            style: AppTypography.subheadline.copyWith(color: subtitle),
          ),
        ],
      ),
    );
  }
}

/// 空账户视图
class _HWEmptyAccountsView extends StatelessWidget {
  final String appName;
  final VoidCallback onRetry;

  const _HWEmptyAccountsView({required this.appName, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return SingleChildScrollView(
      child: AppEmptyState(
        icon: Icons.account_balance_wallet_outlined,
        title: s.g_key_hw_no_accounts_found,
        message: s.g_key_hw_open_ledger_app_hint(appName),
        action: AppButton(
          label: s.g_key_aa_retry,
          expand: false,
          onPressed: onRetry,
        ),
      ),
    );
  }
}

/// 加载更多按钮
class _HWLoadMoreButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onLoadMore;

  const _HWLoadMoreButton({required this.isLoading, required this.onLoadMore});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      child: isLoading
          ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
          : AppButton(
              label: S.of(context).g_key_hw_load_more,
              variant: AppButtonVariant.text,
              expand: false,
              onPressed: onLoadMore,
            ),
    );
  }
}

/// 单个账户列表项
class _HWAccountItem extends StatelessWidget {
  final HardwareWalletAccount account;
  final ValueChanged<String> onCopy;
  final ValueChanged<HardwareWalletAccount> onUse;

  const _HWAccountItem({
    required this.account,
    required this.onCopy,
    required this.onUse,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space6),
      child: AppCard(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space4,
          AppSpacing.space4,
          AppSpacing.space6,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account.displayName,
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      Text(
                        account.derivationPath,
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: S.of(context).g_key_119,
                  onPressed: () => onCopy(account.address),
                  icon: Icon(Icons.copy, color: c.textSecondary, size: 20),
                ),
                IconButton(
                  tooltip: S.of(context).g_key_hw_add,
                  onPressed: () => onUse(account),
                  icon: Icon(Icons.add_circle_outline, color: c.brandOnTint),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space2),
            Padding(
              padding: EdgeInsets.only(right: AppSpacing.space4),
              child: Text(
                account.address,
                style: AppTypography.subheadline.copyWith(color: c.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
