import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/live/presentation/widgets/online_badge.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../prediction/domain/prediction_market.dart';
import '../../prediction/providers/prediction_providers.dart';
import '../../prediction/widgets/create_prediction_sheet.dart';
import '../../prediction/widgets/resolve_prediction_sheet.dart';
import '../../domain/live_beauty_settings.dart';
import '../../services/live_chat_service.dart';
import '../../services/live_video_service.dart';
import '../widgets/live_beauty_sheet.dart';
import '../widgets/danmu_overlay.dart';
import '../widgets/gift_overlay.dart';
import '../widgets/gift_providers.dart';
import '../widgets/live_player_view.dart';

/// 开播端：申请摄像头/麦克风权限 → 创建 Matrix 直播间 → 以主播身份发布
/// 摄像头 + 麦克风。主播同屏可见观众弹幕与在线人数；roomId 可分享给观众。
class GoLivePage extends StatefulWidget {
  const GoLivePage({
    super.key,
    @visibleForTesting this.chatServiceForTesting,
    @visibleForTesting this.videoServiceForTesting,
    @visibleForTesting this.permissionRequestForTesting,
  });

  @visibleForTesting
  final LiveChatService? chatServiceForTesting;

  @visibleForTesting
  final LiveVideoService? videoServiceForTesting;

  @visibleForTesting
  final Future<Map<Permission, PermissionStatus>> Function()?
  permissionRequestForTesting;

  @override
  State<GoLivePage> createState() => _GoLivePageState();
}

class _GoLivePageState extends State<GoLivePage> {
  late final LiveVideoService _video;
  late final LiveChatService _chat;
  Stream<List<LiveDanmu>>? _danmu;
  Timer? _heartbeat;
  final LiveBeautySettingsStore _beautyStore = LiveBeautySettingsStore();
  LiveBeautySettings _beauty = const LiveBeautySettings();

  bool _starting = false;
  bool _live = false;
  bool _videoJoined = false;
  String? _roomId;
  String? _error;
  String? _videoError;

  @override
  void initState() {
    super.initState();
    _video = widget.videoServiceForTesting ?? LiveVideoService();
    _chat = widget.chatServiceForTesting ?? LiveChatService();
    unawaited(
      _beautyStore.load().then((settings) {
        if (mounted) setState(() => _beauty = settings);
      }),
    );
  }

  Future<void> _startLive() async {
    if (_starting) return;
    setState(() {
      _starting = true;
      _error = null;
      _videoError = null;
    });
    try {
      // 1. 权限
      final statuses =
          await (widget.permissionRequestForTesting?.call() ??
              [Permission.camera, Permission.microphone].request());
      // 权限弹窗耗时期间用户可能已退出页面；此刻尚未创建任何资源，直接放弃。
      if (!mounted) return;
      final granted =
          statuses[Permission.camera]?.isGranted == true &&
          statuses[Permission.microphone]?.isGranted == true;
      if (!granted) {
        throw StateError(S.of(context).g_ui3_live_permission_required);
      }

      // 2. 登录 + 创建直播间（Matrix room）
      final roomId = await _chat.createLiveRoom(
        name: '直播 ${DateTime.now().toIso8601String()}',
      );
      // 建房后、发布视频前用户退出：房已建但尚无视频/心跳，只需退房。
      if (!mounted) return await _abortStartup(roomId);

      // 3. 先建立 Matrix 直播层，再尝试发布视频。Matrix 失败必须回滚刚建的
      //    房间；LiveKit 是可降级的视频层，失败时仍允许弹幕、礼物、预测和
      //    判活继续工作，避免一个视频服务故障瘫痪整场直播。
      try {
        await _chat.join(roomId);
        _danmu = _chat.watchDanmu(roomId);
      } catch (_) {
        await _chat.leave(roomId);
        rethrow;
      }

      var videoJoined = false;
      String? videoError;
      try {
        await _video.joinAsBroadcaster(roomId);
        videoJoined = true;
        await _applyBeauty(_beauty);
      } catch (e) {
        videoError = '$e';
        // join 可能已创建了部分本地 LiveKit 状态；尽力清理，但保留该 service
        // 实例供页面最终 dispose，不影响已经建立的 Matrix 直播层。
        try {
          await _video.leave();
        } catch (_) {
          // LiveKit 清理失败不应终止已建立的 Matrix 直播；dispose 时仍会再兜底。
        }
      }
      // 视频尝试完成、心跳启动前用户退出：按实际加入状态清理。
      if (!mounted) {
        return await _abortStartup(roomId, videoJoined: videoJoined);
      }

      // 发布成功后开始上报直播心跳：立即一拍 + 周期刷新 room state/公共目录，
      // 使本房在直播列表判活；停播/崩溃后心跳停止，liveTtl 内自动失活。
      _startHeartbeat(roomId);
      // 心跳已起、最终 setState 前用户退出：三项资源都已建立，全量清理。
      // 此前的真实 bug——dispose() 因 `_roomId`/`_heartbeat` 尚未赋值而误判
      // "无需清理"，导致这三项资源在后台永久脱管运行，只能杀进程才能停止。
      if (!mounted) {
        return await _abortStartup(
          roomId,
          videoJoined: videoJoined,
          heartbeatStarted: true,
        );
      }

      setState(() {
        _live = true;
        _videoJoined = videoJoined;
        _videoError = videoError;
        _roomId = roomId;
        _starting = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _starting = false;
          _error = '$e';
        });
      }
    }
  }

  /// 页面在开播流程完成前被销毁时的清理：按已建立到哪一步分级清理心跳/
  /// 视频会话/Matrix 房间，避免任何一项永久脱管运行。
  Future<void> _abortStartup(
    String roomId, {
    bool videoJoined = false,
    bool heartbeatStarted = false,
  }) async {
    if (heartbeatStarted) {
      _heartbeat?.cancel();
      _heartbeat = null;
      await _chat.markEnded(roomId);
    }
    if (videoJoined) await _video.dispose();
    await _chat.leave(roomId);
  }

  /// 开始/刷新直播心跳。立即上报一拍，之后每 [LiveChatService.heartbeatInterval]
  /// 刷新一次房间 state 和公共目录心跳。
  void _startHeartbeat(String roomId) {
    _heartbeat?.cancel();
    unawaited(_chat.markLive(roomId));
    _heartbeat = Timer.periodic(
      LiveChatService.heartbeatInterval,
      (_) => unawaited(_chat.markLive(roomId)),
    );
  }

  Future<void> _endLive() async {
    final s = S.of(context);
    final confirmed = await AppDialog.confirm(
      context,
      title: s.g_ui3_live_end,
      message: s.g_ui3_live_end_confirm,
      confirmText: s.g_ui3_live_end,
      danger: true,
    );
    if (!confirmed || !mounted) return;
    final roomId = _roomId;
    _heartbeat?.cancel();
    _heartbeat = null;
    await _video.dispose();
    if (roomId != null) {
      // 标记直播结束使房间立即从列表失活，并退出 Matrix room 清理成员占用。
      await _chat.markEnded(roomId);
      await _chat.leave(roomId);
    }
    if (mounted) context.pop();
  }

  Future<void> _applyBeauty(LiveBeautySettings settings) =>
      _video.setBeautySettings(
        smooth: settings.smooth,
        brightness: settings.brightness,
        rosy: settings.rosy,
        filter: settings.filter.name,
        filterStrength: settings.filterStrength,
      );

  Future<void> _showBeautySheet() async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => LiveBeautySheet(
        initial: _beauty,
        onChanged: (settings) {
          setState(() => _beauty = settings);
          unawaited(_applyBeauty(settings));
          unawaited(_beautyStore.save(settings));
        },
        onCompareChanged: (comparing) {
          unawaited(
            _applyBeauty(comparing ? const LiveBeautySettings.off() : _beauty),
          );
        },
      ),
    );
    // Pointer-up can be lost if the sheet is dismissed while comparing.
    await _applyBeauty(_beauty);
  }

  Future<void> _toggleTorch() async {
    final supported = await _video.toggleTorch();
    if (!mounted) return;
    if (!supported) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).g_ui3_live_torch_unsupported)),
      );
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    // 页面被直接销毁（未走 _endLive，如系统返回）时的兜底：停止心跳并失活房间。
    // _video.dispose()（非 leave()）：若 _startLive 的 joinAsBroadcaster 仍在
    // 进行中，其完成后会检测到已释放并自我清理，不留孤儿摄像头/麦克风连接。
    _heartbeat?.cancel();
    final roomId = _roomId;
    _video.dispose();
    if (roomId != null) {
      // 顺序执行（非并发触发）：markEnded 必须先到达服务器再 leave——若二者
      // 并发发起、leave 先完成，服务端可能因已非房间成员拒绝这次状态写入，
      // 让"立即失活"这层保险失效（仍有 90s TTL 兜底，顺序执行才能真正生效）。
      unawaited(_chat.markEnded(roomId).then((_) => _chat.leave(roomId)));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _live ? _buildLiveView() : _buildPrepareView(),
    );
  }

  Widget _buildPrepareView() {
    return SafeArea(
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              tooltip: S.of(context).g_a11y_close,
              icon: const Icon(
                Icons.close,
                color: AppColorTokens.onOverlayPrimary,
              ),
              onPressed: () => context.pop(),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.videocam,
                  color: AppColorTokens.onOverlaySecondary,
                  size: 64,
                ),
                SizedBox(height: AppSpacing.space12),
                if (_error != null) ...[
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space12,
                    ),
                    child: Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: AppTypography.body.copyWith(
                        color: AppColorTokens.dangerOnOverlay,
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.space8),
                ],
                FilledButton.icon(
                  onPressed: _starting ? null : _startLive,
                  icon: _starting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.fiber_manual_record),
                  label: Text(
                    _starting
                        ? S.of(context).g_ui3_live_starting
                        : S.of(context).g_ui3_live_start,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveView() {
    return Stack(
      fit: StackFit.expand,
      children: [
        // 本地摄像头预览。视频服务不可用时保留 Matrix 直播能力，并明确展示
        // 降级状态，避免黑屏被误认为整场直播已经失败。
        if (_videoJoined)
          LivePlayerView(videoService: _video, showLocal: true)
        else
          _VideoUnavailableBackdrop(error: _videoError),

        // 礼物动画层（观众送出、经确定性重放校验的礼物，主播同屏可见）
        if (_roomId != null) GiftOverlay(roomId: _roomId!),

        // 顶部：roomId（可分享）+ 在线人数 + 结束
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space4,
              vertical: AppSpacing.space2,
            ),
            child: Row(
              children: [
                Expanded(child: _RoomIdChip(roomId: _roomId ?? '')),
                if (_roomId != null) _EarningsBadge(roomId: _roomId!),
                if (_video.listenable != null)
                  ListenableBuilder(
                    listenable: _video.listenable!,
                    builder: (context, _) => OnlineBadge(
                      count: _video.participantCount,
                      margin: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space4,
                      ),
                    ),
                  ),
                IconButton(
                  tooltip: S.of(context).g_ui3_live_end,
                  icon: const Icon(
                    Icons.stop_circle,
                    color: AppColorTokens.dangerOnOverlay,
                  ),
                  onPressed: _endLive,
                ),
              ],
            ),
          ),
        ),

        // 弹幕层（主播可见观众评论）
        if (_danmu != null)
          Positioned(
            left: 12,
            right: 0,
            bottom: 96,
            child: DanmuOverlay(stream: _danmu!),
          ),

        // 开预测 / 开奖
        if (_roomId != null)
          Positioned(
            left: 12,
            bottom: 24,
            child: _BroadcasterPredictionButton(roomId: _roomId!),
          ),

        // 主播控制：美颜 / 暂停画面 / 翻转 / 补光 / 麦克风。
        if (_videoJoined)
          Positioned(
            right: 12,
            bottom: 24,
            child: Column(
              children: [
                _CircleButton(
                  label: S.of(context).g_ui3_live_beauty,
                  icon: _beauty.isEnabled
                      ? Icons.face_retouching_natural
                      : Icons.face_retouching_off,
                  onTap: _showBeautySheet,
                ),
                const SizedBox(height: 10),
                ListenableBuilder(
                  listenable: _video.listenable ?? const _NullListenable(),
                  builder: (context, _) => _CircleButton(
                    label: _video.isVideoEnabled
                        ? S.of(context).g_ui3_live_pause_video
                        : S.of(context).g_ui3_live_resume_video,
                    icon: _video.isVideoEnabled
                        ? Icons.videocam
                        : Icons.videocam_off,
                    onTap: _video.toggleCamera,
                  ),
                ),
                const SizedBox(height: 10),
                _CircleButton(
                  label: S.of(context).g_ui3_live_switch_camera,
                  icon: Icons.cameraswitch,
                  onTap: () async {
                    await _video.switchCamera();
                    if (mounted) setState(() {});
                  },
                ),
                const SizedBox(height: 10),
                _CircleButton(
                  label: _video.isTorchEnabled
                      ? S.of(context).g_ui3_live_torch_off
                      : S.of(context).g_ui3_live_torch_on,
                  icon: _video.isTorchEnabled
                      ? Icons.flash_on
                      : Icons.flash_off,
                  onTap: _toggleTorch,
                ),
                const SizedBox(height: 10),
                ListenableBuilder(
                  listenable: _video.listenable ?? const _NullListenable(),
                  builder: (context, _) => _CircleButton(
                    label: _video.isMuted
                        ? S.of(context).g_ui3_live_unmute
                        : S.of(context).g_ui3_live_mute,
                    icon: _video.isMuted ? Icons.mic_off : Icons.mic,
                    onTap: _video.toggleMicrophone,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _VideoUnavailableBackdrop extends StatelessWidget {
  const _VideoUnavailableBackdrop({this.error});

  final String? error;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.videocam_off_outlined,
                color: AppColorTokens.onOverlaySecondary,
                size: 56,
              ),
              SizedBox(height: AppSpacing.space8),
              Text(
                S.of(context).g_ui3_live_video_unavailable,
                textAlign: TextAlign.center,
                style: AppTypography.body.copyWith(
                  color: AppColorTokens.onOverlayPrimary,
                ),
              ),
              if (error != null && error!.isNotEmpty) ...[
                SizedBox(height: AppSpacing.space4),
                Text(
                  error!,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption.copyWith(
                    color: AppColorTokens.onOverlaySecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RoomIdChip extends StatelessWidget {
  const _RoomIdChip({required this.roomId});
  final String roomId;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColorTokens.overlay,
      borderRadius: AppRadius.brLg,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Clipboard.setData(ClipboardData(text: roomId));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.of(context).g_ui3_live_room_id_copied)),
          );
        },
        child: ConstrainedBox(
          // 抬高到可用触控高度（原 ≈26dp < 44dp）。
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.copy,
                  color: AppColorTokens.onOverlaySecondary,
                  size: 14,
                ),
                SizedBox(width: AppSpacing.space2),
                Flexible(
                  child: Text(
                    roomId,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.copyWith(
                      color: AppColorTokens.onOverlayPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Tooltip(
        message: label,
        // Fill on the Material so the ink ripple is not hidden under it.
        child: Material(
          color: AppColorTokens.overlay,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 48,
              height: 48,
              child: Icon(icon, color: AppColorTokens.onOverlayPrimary),
            ),
          ),
        ),
      ),
    );
  }
}

/// 主播礼物收益徽标（金币）。
class _EarningsBadge extends ConsumerWidget {
  const _EarningsBadge({required this.roomId});

  final String roomId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final earnings = ref.watch(giftEarningsProvider(roomId)).asData?.value ?? 0;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: AppColorTokens.overlay,
        borderRadius: AppRadius.brPill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.monetization_on,
            color: AppColorTokens.warningOnOverlay,
            size: 14,
          ),
          SizedBox(width: AppSpacing.space2),
          Text(
            '$earnings',
            style: AppTypography.captionSm.copyWith(
              color: AppColorTokens.onOverlayPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

/// 空 [Listenable]，service 未就绪时占位。
class _NullListenable extends Listenable {
  const _NullListenable();
  @override
  void addListener(VoidCallback listener) {}
  @override
  void removeListener(VoidCallback listener) {}
}

/// 主播预测控制：无活跃市场→开预测；有进行中/待开奖市场→开奖管理。
class _BroadcasterPredictionButton extends ConsumerWidget {
  const _BroadcasterPredictionButton({required this.roomId});

  final String roomId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final markets =
        ref.watch(roomMarketsProvider(roomId)).asData?.value ??
        const <PredictionMarket>[];
    PredictionMarket? active;
    for (final m in markets) {
      if (m.status == MarketStatus.open || m.status == MarketStatus.closed) {
        active = m; // 列表按时间倒序，取最近的活跃市场
        break;
      }
    }
    final hasActive = active != null;
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: AppColorTokens.overlay,
        foregroundColor: AppColorTokens.onOverlayPrimary,
      ),
      onPressed: () {
        if (hasActive) {
          ResolvePredictionSheet.show(context, marketId: active!.id);
        } else {
          CreatePredictionSheet.show(context, roomId: roomId);
        }
      },
      icon: Icon(hasActive ? Icons.gavel : Icons.add_chart),
      label: Text(
        hasActive
            ? S.of(context).g_ui3_pred_resolve
            : S.of(context).g_pred_create_title,
      ),
    );
  }
}
