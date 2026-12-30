import 'package:flutter/material.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../services/live_video_service.dart';

/// LiveKit 视频渲染层。监听 [LiveVideoService] 的会话变化，
/// 全屏渲染主播轨道（观众端）或本地预览（主播端）。
class LivePlayerView extends StatelessWidget {
  const LivePlayerView({
    super.key,
    required this.videoService,
    this.showLocal = false,
    this.onTrackReady,
  });

  final LiveVideoService videoService;

  /// true：渲染本地摄像头预览（主播端）；false：渲染主播远端轨道（观众端）。
  final bool showLocal;
  final VoidCallback? onTrackReady;

  @override
  Widget build(BuildContext context) {
    final listenable = videoService.listenable;
    if (listenable == null) {
      return _Placeholder(text: S.of(context).g_ui3_live_connecting);
    }
    return ListenableBuilder(
      listenable: listenable,
      builder: (context, _) {
        final track = showLocal
            ? videoService.localVideoTrack
            : videoService.primaryVideoTrack;
        if (track == null) {
          return _Placeholder(text: S.of(context).g_ui3_live_waiting_video);
        }
        final ready = onTrackReady;
        if (ready != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted &&
                identical(videoService.primaryVideoTrack, track))
              ready();
          });
        }
        return VideoTrackRenderer(track, fit: VideoViewFit.cover);
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black, // 视频底，深色专用
      child: Center(
        child: Text(
          text,
          style: AppTypography.body.copyWith(
            color: AppColorTokens.onOverlaySecondary,
          ),
        ),
      ),
    );
  }
}
