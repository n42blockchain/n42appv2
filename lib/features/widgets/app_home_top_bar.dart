import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Home Top Bar - Migrated to Riverpod
///
/// Common app bar for main pages with user avatar and notification badge
class AppHomeTopBar extends ConsumerStatefulWidget {
  final GestureTapCallback? onLeftImageClick;
  final String? onLeftImageUri;
  final IconData? leftIconData;
  final bool isText;
  final String? title;
  final List<Widget>? actions;
  final Widget? titleChild;
  final Key? leftActionKey;

  const AppHomeTopBar({
    super.key,
    this.onLeftImageClick,
    this.onLeftImageUri,
    this.leftIconData,
    this.isText = true,
    this.title,
    this.actions,
    this.titleChild,
    this.leftActionKey,
  });

  @override
  ConsumerState<AppHomeTopBar> createState() => _AppHomeTopBarState();
}

class _AppHomeTopBarState extends ConsumerState<AppHomeTopBar> {
  @override
  Widget build(BuildContext context) {
    final userInfo = ref.watch(currentUserProvider);

    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(
        children: [
          _buildLeftWidget(userInfo?.image),
          Expanded(
            child: Center(
              child:
                  widget.titleChild ??
                  (widget.isText
                      ? Text(
                          widget.title ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.headline.copyWith(
                            color: AppColorTokens.of(context).textPrimary,
                          ),
                        )
                      : Image.asset(
                          'assets/images/ast_nft.png',
                          width: AppSpacing.space16,
                          height: AppSpacing.space16,
                          fit: BoxFit.cover,
                          color: AppColorTokens.of(context).textPrimary,
                        )),
            ),
          ),
          ...?widget.actions,
        ],
      ),
    );
  }

  Widget _buildLeftWidget(String? userImage) {
    // Every caller opens the drawer here; the tooltip labels the icon-only
    // control for screen readers. AppTapArea adds visible press feedback.
    final tooltip = widget.onLeftImageClick == null
        ? null
        : MaterialLocalizations.of(context).openAppDrawerTooltip;
    if (widget.leftIconData != null) {
      return AppTapArea(
        key: widget.leftActionKey,
        onTap: widget.onLeftImageClick,
        tooltip: tooltip,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(
            widget.leftIconData,
            size: 22,
            color: AppColorTokens.of(context).brand,
          ),
        ),
      );
    }
    if (widget.onLeftImageUri == null) {
      return AppTapArea(
        key: widget.leftActionKey,
        onTap: widget.onLeftImageClick,
        tooltip: tooltip,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Container(
            width: 32,
            height: 32,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
            child: ImageNetWork(
              imageUrl: userImage ?? '',
              placeholder: "assets/img/person_def_1.png",
            ),
          ),
        ),
      );
    }
    return AppTapArea(
      key: widget.leftActionKey,
      onTap: widget.onLeftImageClick,
      tooltip: tooltip,
      customBorder: const CircleBorder(),
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        child: Image.asset(
          widget.onLeftImageUri ?? "",
          width: 22.0,
          color: AppColorTokens.of(context).textPrimary,
        ),
      ),
    );
  }
}
