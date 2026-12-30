import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/live/prediction/providers/prediction_providers.dart';
import 'package:n42_wallet/features/live/presentation/pages/live_room_page.dart';
import 'package:n42_wallet/features/live/presentation/widgets/gift_economy.dart';
import 'package:n42_wallet/features/live/presentation/widgets/gift_picker_sheet.dart';
import 'package:n42_wallet/features/live/presentation/widgets/gift_providers.dart';
import 'package:n42_wallet/features/live/services/live_chat_service.dart';
import 'package:n42_wallet/features/live/services/live_video_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

// ignore: implementation_imports
import 'package:n42_chat/src/services/voip/livekit_service.dart';

import '../../helpers/widget_test_helpers.dart';

class _Chat extends LiveChatService {
  final joined = Completer<void>();
  final calls = <String>[];
  bool failSend = false;

  @override
  Future<void> join(String roomId) async {
    await joined.future;
    calls.add('joined');
  }

  @override
  Future<void> leave(String roomId) async => calls.add('leave');

  @override
  Stream<List<LiveDanmu>> watchDanmu(String roomId) => const Stream.empty();

  @override
  Stream<String> watchEnter(String roomId) => const Stream.empty();

  @override
  Stream<bool> watchIsRoomLive(String roomId) {
    calls.add('watchLive');
    return const Stream.empty();
  }

  @override
  Stream<List<LiveEvent>> watchEvents(String roomId) => const Stream.empty();

  @override
  String? get myUserId => '@me:m';

  @override
  Future<void> sendEvent(String roomId, Map<String, dynamic> data) async {
    if (failSend) throw StateError('offline');
  }
}

class _Video extends LiveVideoService {
  int joins = 0;

  @override
  Future<LiveKitService> joinAsViewer(String roomId) async {
    joins++;
    throw StateError('no video');
  }

  @override
  Future<void> dispose() async {}
}

void main() {
  const room = '!r:m';

  Future<(_Chat, _Video)> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final chat = _Chat();
    final video = _Video();
    final economy = LiveGiftEconomy(chat);
    addTearDown(economy.dispose);
    await tester.pumpWidget(
      wrapForTest(
        LiveRoomPage(
          roomId: room,
          chatServiceForTesting: chat,
          videoServiceForTesting: video,
        ),
        overrides: [
          giftEconomyProvider.overrideWith((ref) => economy),
          roomMarketsProvider.overrideWith((ref, id) => Stream.value(const [])),
        ],
      ),
    );
    await tester.pump();
    return (chat, video);
  }

  testWidgets('leaving while joining leaves the room once it is joined', (
    tester,
  ) async {
    final (chat, _) = await open(tester);
    await tester.pumpWidget(const SizedBox());
    chat.joined.complete();
    await tester.pump();
    expect(chat.calls.contains('watchLive'), isFalse);
    expect(chat.calls.last, 'leave');
  });

  testWidgets('the top bar sits at the top', (tester) async {
    await open(tester);
    expect(tester.getCenter(find.byIcon(Icons.close)).dy, lessThan(100));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a failed join can be retried', (tester) async {
    final (chat, video) = await open(tester);
    chat.joined.complete();
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text(S.current.g_key_retry));
    await tester.pump();
    expect(video.joins, 2);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a gift that fails to send can be sent again', (tester) async {
    final chat = _Chat()..failSend = true;
    final economy = LiveGiftEconomy(chat);
    addTearDown(economy.dispose);
    await tester.pumpWidget(
      wrapForTest(
        const Scaffold(body: GiftPickerSheet(roomId: room)),
        overrides: [giftEconomyProvider.overrideWith((ref) => economy)],
      ),
    );
    await tester.pump();
    await tester.tap(find.text('🌹'));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text(S.current.g_ui3_send_failed_retry), findsOneWidget);
    final tile = tester.widget<InkWell>(
      find.ancestor(of: find.text('🌹'), matching: find.byType(InkWell)),
    );
    expect(tile.onTap, isNotNull);
  });
}
