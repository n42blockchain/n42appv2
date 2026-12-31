part of 'full_node_page.dart';

/// Payment method UI widgets for [FullNodePage].
mixin _FullNodePageWidgets on State<FullNodePage> {
  _FullNodePageState get _state => this as _FullNodePageState;

  Widget _buildPayMethods() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildPayMethodv2(
          "assets/mining/pay_wallet.png",
          "${S.current.g_mining_key_42}: ${_state.astBalance ?? '—'} ${CoinType.N.name}",
          errTips: S.current.g_mining_key_43,
          isSelected: _state._payMethod == 0,
          onTap: () {
            setState(() {
              _state._payMethod = 0;
            });
          },
          // An unread balance is unknown, not too small.
          isEnough:
              _state.astBalance == null || _state.astBalance! > widget.astNum,
        ),
      ],
    );
  }

  Widget _buildPayMethod(
    String icon,
    String payType, {
    bool isSelected = false,
    GestureTapCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space6,
        ),
        child: Row(
          children: [
            Image.asset(icon, width: AppSpacing.space16, fit: BoxFit.cover),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Text(
                payType,
                style: AppTypography.body.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
            ),
            _buildRadioDot(isSelected),
          ],
        ),
      ),
    );
  }

  Widget _buildPayMethodv2(
    String icon,
    String payType, {
    bool isSelected = false,
    GestureTapCallback? onTap,
    String? errTips,
    bool isEnough = true,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space6,
        ),
        child: Row(
          children: [
            Image.asset(icon, width: AppSpacing.space12, fit: BoxFit.cover),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    payType,
                    style: AppTypography.body.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  if (!isEnough)
                    Text(
                      errTips ?? '',
                      style: AppTypography.footnote.copyWith(
                        color: AppColorTokens.of(context).danger,
                      ),
                    ),
                ],
              ),
            ),
            _buildRadioDot(isSelected),
          ],
        ),
      ),
    );
  }

  /// Shared radio-style dot indicator used by both payment method builders.
  Widget _buildRadioDot(bool isSelected) {
    return Container(
      width: 18.0,
      height: 18.0,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected
            ? AppColorTokens.of(context).success
            : Colors.transparent,
        border: Border.all(
          color: isSelected
              ? Colors.transparent
              : AppColorTokens.of(context).textPrimary,
          width: 1.0,
        ),
      ),
      child: isSelected
          ? Icon(
              Icons.check,
              size: AppSpacing.space6,
              color: AppColorTokens.of(context).bgBase,
            )
          : null,
    );
  }
}
