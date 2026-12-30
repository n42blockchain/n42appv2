import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Search field of the token pages. Searches while typing; the caller owns
/// the debounce.
class TokenSearchField extends StatelessWidget {
  const TokenSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsetsDirectional.only(start: AppSpacing.space6),
      decoration: BoxDecoration(
        borderRadius: AppRadius.brLg,
        color: c.bgSurface,
      ),
      // No max height: the field grows with Dynamic Type instead of clipping.
      constraints: const BoxConstraints(minHeight: 50),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 20, color: c.textSecondary),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: TextField(
              controller: controller,
              style: AppTypography.body.copyWith(color: c.textPrimary),
              textInputAction: TextInputAction.search,
              keyboardType: TextInputType.text,
              autocorrect: false,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: AppSpacing.space6,
                ),
                isCollapsed: true,
                hintText: S.of(context).g_key_163,
                hintStyle: AppTypography.body.copyWith(color: c.textSecondary),
                // The container supplies the surface; every decorator state
                // must stay borderless, including enabledBorder (the app
                // theme adds a global outline that otherwise shows here).
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
              onChanged: onChanged,
              onSubmitted: (_) => onSubmitted(),
            ),
          ),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) => value.text.isEmpty
                ? SizedBox(width: AppSpacing.space6)
                : AppTapArea(
                    tooltip: MaterialLocalizations.of(context)
                        .clearButtonTooltip,
                    onTap: () {
                      controller.clear();
                      onChanged('');
                    },
                    child: Icon(
                      Icons.cancel_rounded,
                      size: 20,
                      color: c.textSecondary,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class TokenIcon extends StatelessWidget {
  const TokenIcon(this.url, {super.key, this.size = 40});

  final String url;
  final double size;

  @override
  Widget build(BuildContext context) => ClipOval(
    child: ImageNetWork(
      imageUrl: url,
      placeholder: 'assets/img/list_default.png',
      width: size,
      height: size,
    ),
  );
}

/// One token or chain that can be added to the wallet.
class TokenListRow extends StatelessWidget {
  const TokenListRow({
    super.key,
    required this.iconUrl,
    required this.name,
    required this.detail,
    this.trailing,
  });

  final String iconUrl;
  final String name;
  final String detail;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        padding: EdgeInsetsDirectional.only(
          start: AppSpacing.space6,
          top: AppSpacing.space6,
          bottom: AppSpacing.space6,
          end: AppSpacing.space4,
        ),
        child: Row(
          children: [
            TokenIcon(iconUrl),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  if (detail.isNotEmpty)
                    Text(
                      detail,
                      style: AppTypography.footnote.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

/// Add / remove control of a [TokenListRow].
class TokenToggleButton extends StatelessWidget {
  const TokenToggleButton({
    super.key,
    required this.added,
    required this.busy,
    required this.onTap,
  });

  final bool added;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    if (busy) {
      return const SizedBox.square(
        dimension: AppTouch.minTarget,
        child: Center(
          child: SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    return AppTapArea(
      onTap: onTap,
      tooltip: added
          ? S.of(context).g_alert_remove
          : S.of(context).g_key_token_discovery_add,
      customBorder: const CircleBorder(),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: added ? c.disabledBg : c.brandSubtle,
          shape: BoxShape.circle,
        ),
        child: Icon(
          added ? Icons.remove : Icons.add,
          size: 20,
          color: added ? c.textPrimary : c.brandOnTint,
        ),
      ),
    );
  }
}
