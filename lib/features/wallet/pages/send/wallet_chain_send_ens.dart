import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/features/wallet/services/ens_service.dart';
import 'package:n42_wallet/features/wallet/utils/validation/address_validator.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_field.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// ENS 解析状态管理 mixin，供 _WalletChainSendState 混入。
///
/// 负责：
/// - 防抖监听地址输入变化
/// - 调用 EnsService 实时解析 ENS 名称
/// - 维护 [ensStatus] / [ensResult] / [confirmedRecipient] 状态
mixin EnsResolveMixin<T extends StatefulWidget> on State<T> {
  EnsService get ensService => EnsServiceProvider.instance;

  EnsResolveStatus ensStatus = EnsResolveStatus.idle;
  EnsResolutionResult? ensResult;
  (bool, String, String, String, String)? confirmedRecipient;
  int ensRevision = 0;

  Timer? ensDebounceTimer;

  /// 判断链是否支持域名解析
  bool isEnsSupported(String coinType) => EnsService.chainSupportsEns(coinType);

  /// 地址输入变化回调，防抖 500ms 后触发解析
  void onToAddressInputChanged(String text, String coinType) {
    cancelEnsTimer();
    final revision = ensRevision;

    if (!isEnsSupported(coinType) ||
        text.isEmpty ||
        !EnsService.isEnsName(text)) {
      if (ensStatus != EnsResolveStatus.idle) {
        setState(() {
          ensStatus = EnsResolveStatus.idle;
          ensResult = null;
        });
      }
      return;
    }

    setState(() {
      ensStatus = EnsResolveStatus.resolving;
      ensResult = null;
    });

    ensDebounceTimer = Timer(const Duration(milliseconds: 500), () {
      _resolveEnsRealtime(text, coinType, revision);
    });
  }

  Future<void> _resolveEnsRealtime(
    String ensName,
    String coinType,
    int revision,
  ) async {
    final result = await ensService.resolveName(
      ensName,
      preferredChain: coinType,
    );
    if (!mounted || revision != ensRevision) return;
    final resolved = result.success && result.address != null;
    setState(() {
      ensStatus = resolved
          ? EnsResolveStatus.resolved
          : EnsResolveStatus.failed;
      ensResult = result;
    });
  }

  void cancelEnsTimer() {
    ensRevision++;
    confirmedRecipient = null;
    ensDebounceTimer?.cancel();
  }
}

/// 地址输入框下方的 ENS 实时解析状态横幅。
///
/// 根据 [status] 展示：
/// - idle → 不渲染（SizedBox.shrink）
/// - resolving → 转圈 + 文字
/// - failed → 橙色警告
/// - resolved → 绿色卡片（可点击复制地址）
class EnsStatusBanner extends StatelessWidget {
  const EnsStatusBanner({
    super.key,
    required this.status,
    required this.result,
  });

  final EnsResolveStatus status;
  final EnsResolutionResult? result;

  @override
  Widget build(BuildContext context) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    final mainTextColor = AppColorTokens.of(context).textPrimary;
    final blueColor = AppColorTokens.of(context).brand;

    return switch (status) {
      EnsResolveStatus.idle => const SizedBox.shrink(),
      EnsResolveStatus.resolving => _ResolvingBanner(
        subtitleColor: subtitleColor,
        blueColor: blueColor,
      ),
      EnsResolveStatus.failed => _FailedBanner(
        message: result?.error ?? S.of(context).g_key_t_50,
      ),
      EnsResolveStatus.resolved =>
        result?.address != null
            ? _ResolvedBanner(
                result: result!,
                subtitleColor: subtitleColor,
                mainTextColor: mainTextColor,
                blueColor: blueColor,
              )
            : const SizedBox.shrink(),
    };
  }
}

class _ResolvingBanner extends StatelessWidget {
  const _ResolvingBanner({
    required this.subtitleColor,
    required this.blueColor,
  });

  final Color subtitleColor;
  final Color blueColor;

  @override
  Widget build(BuildContext context) {
    final su = ScreenUtil();
    final w8 = su.setWidth(8);
    final w20 = su.setWidth(20);

    return Padding(
      padding: EdgeInsets.only(top: w8),
      child: Row(
        children: [
          SizedBox(
            width: w20,
            height: w20,
            child: CircularProgressIndicator(
              strokeWidth: 1.5,
              valueColor: AlwaysStoppedAnimation<Color>(blueColor),
            ),
          ),
          SizedBox(width: w8),
          Flexible(
            child: Text(
              S.of(context).g_key_ens_resolving,
              style: AppTypography.caption.copyWith(color: subtitleColor),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _FailedBanner extends StatelessWidget {
  const _FailedBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final su = ScreenUtil();
    final w6 = su.setWidth(6);
    final warningColor = AppColorTokens.of(context).warning;

    return Padding(
      padding: EdgeInsets.only(top: w6, left: su.setWidth(4)),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: warningColor,
            size: su.setWidth(20),
          ),
          SizedBox(width: w6),
          Expanded(
            child: Text(
              message,
              // Orange text is ~2:1 on the page; the icon keeps the hue.
              style: AppTypography.caption.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResolvedBanner extends StatelessWidget {
  const _ResolvedBanner({
    required this.result,
    required this.subtitleColor,
    required this.mainTextColor,
    required this.blueColor,
  });

  final EnsResolutionResult result;
  final Color subtitleColor;
  final Color mainTextColor;
  final Color blueColor;

  @override
  Widget build(BuildContext context) {
    final su = ScreenUtil();
    final w8 = su.setWidth(8);
    final resolvedAddr = result.address!;
    final shortAddr = AddressValidator.getAddressPreview(
      resolvedAddr,
      prefixLength: 6,
      suffixLength: 4,
    );
    final successColor = AppColorTokens.of(context).success;

    return InkWell(
      borderRadius: BorderRadius.circular(w8),
      onTap: () {
        Clipboard.setData(ClipboardData(text: resolvedAddr));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).g_key_ens_copy_address),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(top: w8),
        // Full-width copy row, at least 44pt tall (was ~37pt).
        constraints: BoxConstraints(minHeight: AppTouch.target),
        padding: EdgeInsets.symmetric(
          horizontal: su.setWidth(12),
          vertical: w8,
        ),
        decoration: BoxDecoration(
          color: successColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(w8),
          border: Border.all(color: successColor.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Icon(
              Icons.check_circle_outline,
              color: successColor,
              size: su.setWidth(20),
            ),
            SizedBox(width: w8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(context).g_key_ens_resolved_address,
                    style: AppTypography.captionSm.copyWith(
                      color: subtitleColor,
                    ),
                  ),
                  Text(
                    shortAddr,
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: mainTextColor,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
            if (result.sourceChain != null)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: su.setWidth(6),
                  vertical: su.setWidth(3),
                ),
                decoration: BoxDecoration(
                  color: blueColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(su.setWidth(5)),
                ),
                child: Text(
                  result.sourceChain!,
                  style: AppTypography.captionSm.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.of(context).brandOnTint,
                  ),
                ),
              ),
            SizedBox(width: su.setWidth(4)),
            Icon(
              Icons.copy_rounded,
              color: subtitleColor,
              size: su.setWidth(18),
            ),
          ],
        ),
      ),
    );
  }
}
