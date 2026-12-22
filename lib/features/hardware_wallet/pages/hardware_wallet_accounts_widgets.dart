// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'hardware_wallet_accounts_page.dart';

/// 常用主题色快捷方法
Color _hwSubtitleColor(BuildContext context) =>
    AppColorTokens.of(context).textSubtitle;

Color _hwBlueColor(BuildContext context) => AppColorTokens.of(context).brand;

Color _hwTextColor(BuildContext context) =>
    AppColorTokens.of(context).textPrimary;

/// 未连接状态视图
class _HWNotConnectedView extends StatelessWidget {
  final VoidCallback onGoBack;

  const _HWNotConnectedView({required this.onGoBack});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final subtitle = _hwSubtitleColor(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bluetooth_disabled, size: 40.0, color: subtitle),
          SizedBox(height: AppSpacing.space4),
          Text(
            s.g_key_hw_not_connected,
            style: AppTypography.headline.copyWith(
              fontWeight: FontWeight.w400,
              color: subtitle,
            ),
          ),
          SizedBox(height: 10.0),
          AppButton(
            label: s.g_key_hw_go_back,
            expand: false,
            onPressed: onGoBack,
          ),
        ],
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
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      padding: EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: Row(
        children: [
          Container(
            width: AppSpacing.space12,
            height: AppSpacing.space12,
            decoration: BoxDecoration(
              color: AppColorTokens.of(context).success.withAlpha(30),
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: Icon(
              Icons.check_circle,
              color: AppColorTokens.of(context).success,
              size: 14.0,
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  device.name,
                  style: AppTypography.bodyStrong.copyWith(
                    color: _hwTextColor(context),
                  ),
                ),
                Text(
                  S.of(context).g_key_hw_connected,
                  style: AppTypography.caption.copyWith(
                    color: AppColorTokens.of(context).success,
                  ),
                ),
              ],
            ),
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
    final blueColor = _hwBlueColor(context);
    final textColor = _hwTextColor(context);
    final subtitle = _hwSubtitleColor(context);

    return Container(
      height: AppTouch.scaled(80),
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: coins.length,
        itemBuilder: (context, index) {
          final coin = coins[index];
          final isSelected = coin['symbol'] == selectedCoinType;

          return GestureDetector(
            onTap: () => onCoinSelected(coin['symbol']!),
            child: Container(
              margin: EdgeInsets.only(right: 6.0),
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
              decoration: BoxDecoration(
                color: isSelected
                    ? blueColor
                    : AppColorTokens.of(context).bgSurface,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    coin['symbol']!,
                    style: AppTypography.bodySm.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? AppColorTokens.of(context).onBrandFill
                          : textColor,
                    ),
                  ),
                  SizedBox(width: AppSpacing.space2),
                  Text(
                    coin['name']!,
                    style: AppTypography.caption.copyWith(
                      color: isSelected
                          ? AppColorTokens.of(context).onBrandFill
                          : subtitle,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// 加载中视图
class _HWLoadingView extends StatelessWidget {
  const _HWLoadingView();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final subtitle = _hwSubtitleColor(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          SizedBox(height: 10.0),
          Text(
            s.g_key_hw_loading_accounts,
            textAlign: TextAlign.center,
            style: AppTypography.bodySm.copyWith(color: subtitle),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            s.g_key_hw_loading_hint,
            textAlign: TextAlign.center,
            style: AppTypography.caption.copyWith(color: subtitle),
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
    final subtitle = _hwSubtitleColor(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_balance_wallet_outlined,
            size: 30.0,
            color: subtitle,
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            S.of(context).g_key_hw_no_accounts_found,
            style: AppTypography.body.copyWith(color: subtitle),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            S.of(context).g_key_hw_open_ledger_app_hint(appName),
            textAlign: TextAlign.center,
            style: AppTypography.caption.copyWith(color: subtitle),
          ),
          SizedBox(height: 10.0),
          AppButton(
            label: S.of(context).g_key_aa_retry,
            expand: false,
            onPressed: onRetry,
          ),
        ],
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
    final blueColor = _hwBlueColor(context);
    final textColor = _hwTextColor(context);

    return Container(
      margin: EdgeInsets.only(bottom: 6.0),
      padding: EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 20.0,
                height: 20.0,
                decoration: BoxDecoration(
                  color: blueColor.withAlpha(30),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${account.index + 1}',
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: blueColor,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 6.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.displayName,
                      style: AppTypography.bodyStrong.copyWith(
                        color: textColor,
                      ),
                    ),
                    SizedBox(height: 2.0),
                    Text(
                      account.derivationPath,
                      style: AppTypography.caption.copyWith(
                        color: _hwSubtitleColor(context),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: S.of(context).g_key_119,
                onPressed: () => onCopy(account.address),
                icon: Icon(
                  Icons.copy,
                  color: blueColor,
                  size: AppSpacing.space6,
                ),
              ),
              IconButton(
                tooltip: S.of(context).g_key_hw_add,
                onPressed: () => onUse(account),
                icon: Icon(
                  Icons.add_circle_outline,
                  color: AppColorTokens.of(context).success,
                  size: 14.0,
                ),
              ),
            ],
          ),
          SizedBox(height: 6.0),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              color: blueColor.withAlpha(10),
              borderRadius: BorderRadius.circular(AppSpacing.space2),
            ),
            child: Text(
              account.address,
              style: AppTypography.caption.copyWith(
                fontFamily: 'monospace',
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
