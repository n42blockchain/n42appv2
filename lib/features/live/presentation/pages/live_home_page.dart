import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

import '../../services/live_chat_service.dart';

/// 直播广场。提供：① 输入 roomId 进房；② 从 Matrix 公共目录发现正在直播的
/// 公开房间；③ 开始直播。
class LiveHomePage extends StatefulWidget {
  const LiveHomePage({super.key});

  @override
  State<LiveHomePage> createState() => _LiveHomePageState();
}

class _LiveHomePageState extends State<LiveHomePage> {
  final TextEditingController _roomController = TextEditingController();
  final LiveChatService _chat = LiveChatService();
  List<LiveRoomSummary>? _rooms;
  bool _loadingRooms = false;
  String? _roomsError;

  @override
  void dispose() {
    _roomController.dispose();
    super.dispose();
  }

  void _enterRoom(String roomId) {
    final id = roomId.trim();
    if (id.isEmpty) return;
    context.push('/live/room/${Uri.encodeComponent(id)}');
  }

  Future<void> _loadRooms() async {
    setState(() {
      _loadingRooms = true;
      _roomsError = null;
    });
    try {
      final rooms = await _chat.discoverPublicLiveRooms();
      if (mounted) setState(() => _rooms = rooms);
    } catch (e) {
      if (mounted) setState(() => _roomsError = '$e');
    } finally {
      if (mounted) setState(() => _loadingRooms = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final l10n = S.of(context);

    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: AppBarWidget(
        backgroundColor: c.bgBase,
        // 嵌入主 App（从聊天「发现」进入）时关闭返回；独立运行时 maybePop 无副作用。
        leading: IconButton(
          tooltip: l10n.g_a11y_close,
          icon: Icon(Icons.close, color: c.textPrimary),
          onPressed: () =>
              Navigator.of(context, rootNavigator: true).maybePop(),
        ),
        titleWidget: Text(
          'N42 Live',
          style: AppTypography.headline.copyWith(color: c.textPrimary),
        ),
        actions: [
          IconButton(
            tooltip: l10n.g_ui3_live_start,
            icon: Icon(Icons.videocam, color: c.brand),
            onPressed: () => context.push('/live/go'),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _roomController,
                    label: l10n.g_ui_room_id,
                    hint: '!xxxxx:m.si46.world',
                    onSubmitted: _enterRoom,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                AppButton(
                  label: l10n.g_ui3_live_enter,
                  expand: false,
                  onPressed: () => _enterRoom(_roomController.text),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space8),
            Row(
              children: [
                Text(
                  l10n.g_ui3_live_list,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
                const Spacer(),
                AppButton(
                  variant: AppButtonVariant.text,
                  expand: false,
                  icon: _loadingRooms ? null : Icons.refresh,
                  loading: _loadingRooms,
                  label: l10n.g_key_bridge_refresh,
                  onPressed: _loadingRooms ? null : _loadRooms,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space4),
            Expanded(child: _buildRoomList(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomList(BuildContext context) {
    final c = AppColorTokens.of(context);
    final l10n = S.of(context);

    if (_roomsError != null) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.space12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.g_ui3_live_load_failed('$_roomsError'),
                textAlign: TextAlign.center,
                style: AppTypography.bodySm.copyWith(color: c.danger),
              ),
              SizedBox(height: AppSpacing.space8),
              AppButton(
                label: l10n.g_key_bridge_refresh,
                variant: AppButtonVariant.secondary,
                expand: false,
                onPressed: _loadRooms,
              ),
            ],
          ),
        ),
      );
    }
    if (_rooms == null) {
      return AppEmptyState(
        icon: Icons.live_tv,
        title: l10n.g_ui3_live_browse_title,
        message: l10n.g_ui3_live_browse_hint,
        action: AppButton(
          label: l10n.g_key_bridge_refresh,
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: _loadRooms,
        ),
      );
    }
    final rooms = _rooms!;
    if (rooms.isEmpty) {
      return AppEmptyState(
        icon: Icons.inbox_outlined,
        title: l10n.g_ui3_live_empty,
        action: AppButton(
          label: l10n.g_key_bridge_refresh,
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: _loadRooms,
        ),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      itemCount: rooms.length,
      itemBuilder: (context, i) {
        final r = rooms[i];
        return Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.space4),
          child: AppCard(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space4,
              vertical: AppSpacing.space2,
            ),
            onTap: () => _enterRoom(r.id),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: c.brandSubtle,
                child: Icon(Icons.live_tv, color: c.brandOnTint),
              ),
              title: Text(
                r.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body.copyWith(color: c.textPrimary),
              ),
              subtitle: Text(
                l10n.g_ui3_live_viewers(r.memberCount),
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
              ),
              trailing: const _LiveBadge(),
            ),
          ),
        );
      },
    );
  }
}

/// 直播中徽标（红点 + LIVE）。
class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    final danger = AppColorTokens.of(context).danger;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: danger.withValues(alpha: 0.15),
        borderRadius: AppRadius.brPill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: danger, shape: BoxShape.circle),
          ),
          SizedBox(width: AppSpacing.space2),
          Text(
            S.of(context).g_key_badge_live,
            style: AppTypography.captionSm.copyWith(
              color: danger,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
