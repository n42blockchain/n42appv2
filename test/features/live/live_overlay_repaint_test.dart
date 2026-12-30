import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/live/presentation/widgets/danmu_overlay.dart';
import 'package:n42_wallet/features/live/presentation/widgets/enter_room_banner.dart';
import 'package:n42_wallet/features/live/presentation/widgets/like_burst.dart';
import 'package:n42_wallet/features/live/services/live_chat_service.dart';

import '../../helpers/widget_test_helpers.dart';

/// Stands in for the video: counts how often it is painted again.
class _Backdrop extends CustomPainter {
  int paints = 0;

  @override
  void paint(Canvas canvas, Size size) => paints++;

  @override
  bool shouldRepaint(_Backdrop old) => false;
}

void main() {
  Future<_Backdrop> mount(WidgetTester tester, Widget overlay) async {
    final backdrop = _Backdrop();
    await tester.pumpWidget(
      wrapForTest(
        Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(painter: backdrop),
              Align(alignment: Alignment.bottomLeft, child: overlay),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    return backdrop;
  }

  testWidgets('floating hearts do not repaint what is below', (tester) async {
    final likes = LikeBurstController();
    addTearDown(likes.dispose);
    final backdrop = await mount(
      tester,
      SizedBox.expand(child: LikeBurstLayer(controller: likes)),
    );
    final before = backdrop.paints;
    likes.burst();
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(backdrop.paints - before, 0);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsNothing);
  });

  testWidgets('comments and arrivals do not repaint what is below', (
    tester,
  ) async {
    final comments = StreamController<List<LiveDanmu>>.broadcast();
    final arrivals = StreamController<String>.broadcast();
    addTearDown(comments.close);
    addTearDown(arrivals.close);
    final backdrop = await mount(
      tester,
      SizedBox(
        height: 300,
        child: Stack(
          children: [
            EnterRoomBanner(enterStream: arrivals.stream),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 240,
              child: DanmuOverlay(stream: comments.stream),
            ),
          ],
        ),
      ),
    );
    comments.add(const []);
    arrivals.add('@ann:m');
    await tester.pumpAndSettle();
    final before = backdrop.paints;
    for (var i = 1; i < 20; i++) {
      comments.add([
        for (var j = 0; j < i; j++)
          LiveDanmu(id: '$j', sender: 'ann', text: 'hello $j', isMe: false),
      ]);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(backdrop.paints - before, 0);
    await tester.pump(const Duration(seconds: 4));
  });
}
