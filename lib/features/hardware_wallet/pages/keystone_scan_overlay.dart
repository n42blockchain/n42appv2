// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'keystone_sign_page.dart';

/// 扫描框遮罩 Painter
class _ScanOverlayPainter extends CustomPainter {
  final double scanBoxSize;
  final Color borderColor;

  _ScanOverlayPainter({required this.scanBoxSize, required this.borderColor});

  /// 便捷构建方法：返回带遮罩的全屏 Widget
  static Widget buildOverlay(BuildContext context) {
    const scanBoxSize = 240.0;
    return CustomPaint(
      painter: _ScanOverlayPainter(
        scanBoxSize: scanBoxSize,
        borderColor: AppColorTokens.of(context).brand,
      ),
      child: const SizedBox.expand(),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black54;

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final half = scanBoxSize / 2;

    final outerRect = Rect.fromLTWH(0, 0, size.width, size.height);
    final innerRect = Rect.fromLTRB(
      centerX - half,
      centerY - half,
      centerX + half,
      centerY + half,
    );

    final path = Path()
      ..addRect(outerRect)
      ..addRect(innerRect)
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(path, paint);

    // Corner brackets
    final bracketPaint = Paint()
      ..color = borderColor
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const cornerLen = 24.0;
    final r = innerRect;

    // Top-left
    canvas.drawLine(r.topLeft, r.topLeft.translate(cornerLen, 0), bracketPaint);
    canvas.drawLine(r.topLeft, r.topLeft.translate(0, cornerLen), bracketPaint);
    // Top-right
    canvas.drawLine(
      r.topRight,
      r.topRight.translate(-cornerLen, 0),
      bracketPaint,
    );
    canvas.drawLine(
      r.topRight,
      r.topRight.translate(0, cornerLen),
      bracketPaint,
    );
    // Bottom-left
    canvas.drawLine(
      r.bottomLeft,
      r.bottomLeft.translate(cornerLen, 0),
      bracketPaint,
    );
    canvas.drawLine(
      r.bottomLeft,
      r.bottomLeft.translate(0, -cornerLen),
      bracketPaint,
    );
    // Bottom-right
    canvas.drawLine(
      r.bottomRight,
      r.bottomRight.translate(-cornerLen, 0),
      bracketPaint,
    );
    canvas.drawLine(
      r.bottomRight,
      r.bottomRight.translate(0, -cornerLen),
      bracketPaint,
    );
  }

  @override
  bool shouldRepaint(_ScanOverlayPainter old) =>
      old.scanBoxSize != scanBoxSize || old.borderColor != borderColor;
}

/// Shows how many frames of an animated QR code have been read.
class _ScanProgressPill extends StatelessWidget {
  final KeystoneScanSession session;

  const _ScanProgressPill({required this.session});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: AppSpacing.space8,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space4,
          ),
          decoration: BoxDecoration(
            color: Colors.black.withAlpha(160),
            borderRadius: AppRadius.brPill,
          ),
          child: Text(
            '${session.receivedPartCount} / ${session.expectedPartCount}',
            style: AppTypography.headline.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}

/// Keystone 扫描错误卡片组件
class _KeystoneScanErrorCard extends StatelessWidget {
  final String error;
  final VoidCallback? onRetry;

  const _KeystoneScanErrorCard({required this.error, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: c.danger),
          SizedBox(height: AppSpacing.space4),
          Text(
            error,
            style: AppTypography.subheadline.copyWith(color: c.textPrimary),
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            SizedBox(height: AppSpacing.space6),
            AppButton(
              label: S.of(context).g_key_aa_retry,
              variant: AppButtonVariant.secondary,
              onPressed: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}
