import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/live/presentation/pages/live_home_page.dart';
import 'package:n42_wallet/features/live/services/live_chat_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../helpers/widget_test_helpers.dart';

class _Chat extends LiveChatService {
  var answer = Completer<List<LiveRoomSummary>>();

  @override
  Future<List<LiveRoomSummary>> discoverPublicLiveRooms({int limit = 50}) =>
      answer.future;
}

void main() {
  testWidgets('room list goes from skeleton to error to rooms', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final chat = _Chat();
    await tester.pumpWidget(
      wrapForTest(
        LiveHomePage(chatServiceForTesting: chat),
        textScaler: const TextScaler.linear(1.3),
      ),
    );
    await tester.tap(find.text(S.current.g_key_bridge_refresh).last);
    await tester.pump();
    expect(find.byType(AppEmptyState), findsNothing);

    chat.answer.completeError(StateError('directory offline'));
    await tester.pumpAndSettle();
    expect(find.textContaining('directory offline'), findsOneWidget);

    chat.answer = Completer()
      ..complete([
        for (var i = 0; i < 3; i++)
          LiveRoomSummary(
            id: '!$i:m',
            name: 'Evening market talk with a rather long title $i',
            memberCount: 128,
            isLive: true,
          ),
      ]);
    await tester.tap(find.text(S.current.g_key_retry));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_key_badge_live), findsNWidgets(3));
    expect(tester.takeException(), isNull);
  });
}
