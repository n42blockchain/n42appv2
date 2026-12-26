import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

import '../../services/live_chat_service.dart';

/// 直播广场。提供：① 输入 roomId 进房；② 从 Matrix 公共目录发现正在直播的
/// 公开房间；③ 开始直播。
class LiveHomePage extends StatefulWidget {
  const LiveHomePage({
    super.key,
    @visibleForTesting this.chatServiceForTesting,
  });

  @visibleForTesting
  final LiveChatService? chatServiceForTesting;

  @override
  State<LiveHomePage> createState() => _LiveHomePageState();
}

class _LiveHomePageState extends State<LiveHomePage> {
  final TextEditingController _roomController = TextEditingController();
  late final LiveChatService _chat =
      widget.chatServiceForTesting ?? LiveChatService();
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
      body: SafeArea(
        top: false,
        minimum: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space8,
          AppSpacing.space8,
          0,
        ),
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
            SizedBox(height: AppSpacing.space12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.g_ui3_live_list,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                ),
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

    if (_loadingRooms && (_rooms == null || _roomsError != null)) {
      return const _RoomListSkeleton();
    }
    if (_roomsError != null) {
      return AppEmptyState(
        icon: Icons.cloud_off_outlined,
        title: l10n.g_key_5,
        message: _roomsError,
        action: AppButton(
          label: l10n.g_key_retry,
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: _loadRooms,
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
    return CustomScrollView(
      slivers: [
        DecoratedSliver(
          decoration: BoxDecoration(
            color: c.bgSurface,
            borderRadius: AppRadius.brXl,
          ),
          sliver: SliverList.separated(
            itemCount: rooms.length,
            separatorBuilder: (_, _) => Divider(
              height: 0.5,
              thickness: 0.5,
              indent: 40 + AppSpacing.space8 + AppSpacing.space6,
              endIndent: 0,
              color: c.border,
            ),
            itemBuilder: (context, i) =>
                _RoomRow(room: rooms[i], onTap: () => _enterRoom(rooms[i].id)),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space8)),
      ],
    );
  }
}

class _RoomRow extends StatelessWidget {
  const _RoomRow({required this.room, required this.onTap});

  final LiveRoomSummary room;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final l10n = S.of(context);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brXl,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space6,
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: c.brandSubtle,
                child: Icon(Icons.live_tv, color: c.brandOnTint),
              ),
              SizedBox(width: AppSpacing.space6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      room.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body.copyWith(color: c.textPrimary),
                    ),
                    Text(
                      l10n.g_ui3_live_viewers(room.memberCount),
                      style: AppTypography.footnote.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              AppBadge(
                label: l10n.g_key_badge_live,
                tone: AppBadgeTone.danger,
                dot: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Three still rows in the shape of the list.
class _RoomListSkeleton extends StatelessWidget {
  const _RoomListSkeleton();

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    Widget bar(double width) => Container(
      width: width,
      height: 12,
      margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      decoration: BoxDecoration(
        color: c.disabledBg,
        borderRadius: AppRadius.brSm,
      ),
    );
    return Align(
      alignment: Alignment.topCenter,
      child: AppCard(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space4,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++)
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
                child: Row(
                  children: [
                    CircleAvatar(backgroundColor: c.disabledBg),
                    SizedBox(width: AppSpacing.space6),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [bar(160), bar(80)],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
