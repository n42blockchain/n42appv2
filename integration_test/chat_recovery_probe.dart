// Debug-only simulator entry point. Optional local Matrix fixture only.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart' show find;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:matrix/matrix.dart' as matrix;
import 'package:matrix/src/utils/cached_stream_controller.dart';
import 'package:mocktail/mocktail.dart';
import 'package:n42_chat/src/core/di/injection.dart';
import 'package:n42_chat/src/core/encryption/token_device_session.dart';
import 'package:n42_chat/src/core/services/mini_app_security_service.dart';
import 'package:n42_chat/src/core/services/url_preview_service.dart';
import 'package:n42_chat/src/data/datasources/local/chat_history_clear_store.dart';
import 'package:n42_chat/src/data/datasources/local/preferences_datasource.dart';
import 'package:n42_chat/src/data/datasources/matrix/matrix_client_manager.dart';
import 'package:n42_chat/src/data/datasources/matrix/matrix_message_datasource.dart';
import 'package:n42_chat/src/data/repositories/message_repository_impl.dart';
import 'package:n42_chat/src/domain/entities/account_action_origin.dart';
import 'package:n42_chat/src/domain/entities/mini_app_entity.dart';
import 'package:n42_chat/src/presentation/pages/mini_app/mini_app_page.dart';
import 'package:n42_chat/src/presentation/widgets/chat/url_preview_widget.dart';
import 'package:path_provider/path_provider.dart';

import 'chat_codec_probe.dart';
import 'chat_loopback_checks.dart';

class _Client extends Mock implements matrix.Client {}

class _Manager extends Mock implements MatrixClientManager {}

class _Room extends Mock implements matrix.Room {}

class _Timeline extends Mock implements matrix.Timeline {}

class _Preferences extends Mock implements PreferencesDataSource {}

class _Policy extends MiniAppSecurityService {
  final ready = Completer<void>();
  @override
  Future<void> refresh() => ready.future;
}

const room = '!recovery:fixture.test';
const owner = '@owner:fixture.test';
void check(bool ok, String step) {
  if (!ok) throw StateError(step);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(home: Scaffold(body: Text('Recovery check'))));
  final file = File(
    '${(await getApplicationDocumentsDirectory()).path}/chat-qa.json',
  );
  const live = bool.fromEnvironment('CHAT_LOOPBACK_QA');
  var stage = 'restore';
  var previousCycle = 0;
  try {
    final prior = await file.exists()
        ? jsonDecode(await file.readAsString())['cycle'] as int
        : 0;
    previousCycle = prior;
    final cycle = prior + 1;
    final store = ChatHistoryClearStore();
    final previous = await store.read(
      ownerUserId: owner,
      roomId: room,
      isCurrent: () => true,
    );
    check((previous?.millisecondsSinceEpoch ?? 0) == prior, 'cold restore');
    check(
      await store.read(
            ownerUserId: '@other:fixture.test',
            roomId: room,
            isCurrent: () => true,
          ) ==
          null,
      'owner isolation',
    );
    var replay = false;
    if (live) {
      stage = 'loopback';
      await runLoopbackChecks(file.parent);
      stage = 'signed-link';
      replay = await checkSignedReentry(file.parent);
    }
    stage = 'local';
    await _syncRecovery();
    await _deviceCheck();
    stage = 'screens';
    await _screenChecks();
    stage = 'privacy';
    await _privacyChecks();
    stage = 'codecs';
    final timings = await checkCodecs();
    await store.clearThrough(
      ownerUserId: owner,
      roomId: room,
      boundary: DateTime.fromMillisecondsSinceEpoch(cycle, isUtc: true),
      isCurrent: () => true,
    );
    await file.writeAsString(
      jsonEncode({
        'cycle': cycle,
        'passed': true,
        'loopback': live,
        'replay': replay,
        'membership': live,
        'privacy': true,
        'decodeUs': timings,
      }),
      flush: true,
    );
    debugPrint('N42_RECOVERY_PASS $cycle');
  } catch (e, stack) {
    debugPrint('N42_RECOVERY_FAIL $stage ${e.runtimeType} $stack');
    await file.writeAsString(
      jsonEncode({
        'cycle': previousCycle,
        'passed': false,
        'stage': stage,
        'error': e.runtimeType.toString(),
      }),
      flush: true,
    );
  }
}

Future<void> _syncRecovery() async {
  final client = _Client();
  final manager = _Manager();
  final target = _Room();
  final timeline = _Timeline();
  final sync = CachedStreamController<matrix.SyncUpdate>();
  when(() => manager.client).thenReturn(client);
  when(() => client.userID).thenReturn(owner);
  when(() => client.getRoomById(room)).thenReturn(target);
  when(() => client.onSync).thenReturn(sync);
  final events = CachedStreamController<matrix.Event>();
  when(() => client.onTimelineEvent).thenReturn(events);
  when(() => client.encryptionEnabled).thenReturn(false);
  when(() => target.id).thenReturn(room);
  when(() => target.client).thenReturn(client);
  when(() => target.getTimeline(onUpdate: any(named: 'onUpdate')))
      .thenAnswer((_) async => timeline);
  when(() => timeline.events).thenReturn([]);
  var calls = 0;
  when(() => timeline.requestHistory(historyCount: any(named: 'historyCount')))
      .thenAnswer((call) async {
        if (call.namedArguments[#historyCount] == 50 && ++calls == 1) {
          throw TimeoutException('fixture');
        }
      });
  final source = MatrixMessageDataSource(manager);
  final repo = MessageRepositoryImpl(source, manager, _Preferences());
  final stream = StreamIterator(repo.watchMessages(room));
  try {
    check(await stream.moveNext(), 'initial timeline');
    for (var i = 0; i < 3; i++) {
      sync.add(
        matrix.SyncUpdate.fromJson({
          'next_batch': 's$i',
          'rooms': {
            'join': {
              room: {
                'timeline': {'limited': i == 0, 'events': <Object>[]},
              },
            },
          },
        }),
      );
      check(
        await stream.moveNext().timeout(const Duration(seconds: 3)),
        'sync',
      );
      check(calls == (i == 0 ? 1 : 2), 'retry count');
    }
    when(client.isLogged).thenReturn(true);
    when(() => client.accessToken).thenReturn('fixture-a');
    when(() => target.encrypted).thenReturn(false);
    when(() => client.getRoomById(room)).thenAnswer((_) {
      when(() => client.accessToken).thenReturn('fixture-b');
      return target;
    });
    var rejected = false;
    try {
      await source.sendTextMessage(room, 'fixture', transactionId: 'scheduled');
    } on StateError {
      rejected = true;
    }
    check(rejected, 'stale send');
    verifyNever(() => target.sendTextEvent(any(), txid: any(named: 'txid')));
  } finally {
    await stream.cancel();
    repo.disposeAllTimelines();
    await events.close();
    await sync.close();
  }
}

Future<void> _deviceCheck() async {
  var wrong = true;
  var queries = 0;
  final api = matrix.MatrixApi(
    homeserver: Uri.https('fixture.test'),
    accessToken: 'fixture',
    httpClient: MockClient((req) async {
      if (req.url.path.endsWith('/whoami')) {
        return http.Response(
          jsonEncode({'user_id': owner, 'device_id': wrong ? 'OTHER' : 'NEW'}),
          200,
        );
      }
      queries++;
      return http.Response('{"device_keys":{}}', 200);
    }),
  );
  try {
    await validateFreshTokenDevice(api, owner, 'NEW');
    throw StateError('wrong device accepted');
  } on SessionReauthenticationRequired {
    check(queries == 0, 'premature key query');
  }
  wrong = false;
  await validateFreshTokenDevice(api, owner, 'NEW');
  check(queries == 1, 'fresh session');
}

Future<void> _screenChecks() async {
  final policy = _Policy();
  getIt.registerSingleton<MiniAppSecurityService>(policy);
  // Catalog entries are unavailable until launch. Exercise policy refresh
  // with an enabled fixture without changing the production catalog.
  final app = BuiltInMiniApps.all.first;
  var active = true;
  runApp(
    MaterialApp(
      home: MiniAppPage(
        app: MiniAppEntity(
          id: app.id,
          name: app.name,
          description: app.description,
          url: app.url,
          iconUrl: app.iconUrl,
          category: app.category,
          permissions: app.permissions,
          isBuiltIn: app.isBuiltIn,
          isAvailable: true,
        ),
        roomId: room,
        origin: AccountActionOrigin(Object(), () => active),
      ),
    ),
  );
  await WidgetsBinding.instance.endOfFrame;
  check(
    find.byType(CircularProgressIndicator).evaluate().isNotEmpty,
    'pending policy',
  );
  active = false;
  policy.ready.complete();
  await _waitText('Session expired, please login again');
  check(find.byIcon(Icons.refresh).evaluate().isEmpty, 'stale retry');
  final old = Completer<http.Response>();
  var previewRequested = false;
  final service = UrlPreviewService(
    clientFactory: () => MockClient((request) async {
      if (request.url.host.startsWith('xn--')) previewRequested = true;
      return request.url.host == 'old.test'
          ? old.future
          : http.Response('<title>Current</title>', 200);
    }),
  );
  Future<void> show(String host) async {
    runApp(
      MaterialApp(
        home: Scaffold(
          body: SafeArea(
            child: UrlPreviewWidget(
              previewService: service,
              url: 'https://$host/',
            ),
          ),
        ),
      ),
    );
    await WidgetsBinding.instance.endOfFrame;
  }

  await show('old.test');
  await show('current.test');
  await _waitText('current.test');
  old.complete(http.Response('<title>Stale</title>', 200));
  await WidgetsBinding.instance.endOfFrame;
  await WidgetsBinding.instance.endOfFrame;
  check(
    find.text('Current').evaluate().isNotEmpty &&
        find.text('Stale').evaluate().isEmpty,
    'late preview',
  );
  await show('xn--bcher-kva.test');
  await _waitText('https://xn--bcher-kva.test');
  final button =
      find.byWidgetPredicate((w) => w is TextButton).evaluate().single.widget
          as TextButton;
  button.onPressed!();
  await _waitText('Cancel');
  final cancel =
      find.widgetWithText(TextButton, 'Cancel').evaluate().single.widget
          as TextButton;
  cancel.onPressed!();
  await WidgetsBinding.instance.endOfFrame;
  check(!previewRequested, 'unexpected network preview');
  await getIt.unregister<MiniAppSecurityService>();
  policy.dispose();
}

Future<void> _waitText(String text) async {
  for (var i = 0; i < 60; i++) {
    await WidgetsBinding.instance.endOfFrame;
    if (find.text(text).evaluate().isNotEmpty) return;
  }
  throw StateError('missing $text');
}

Future<void> _privacyChecks() async {
  String? account = owner;
  final prefs = PreferencesDataSource(translationOwner: () => account);
  await prefs.saveTranslationCache('m', 'es', 'fixture');
  await prefs.saveTranslationSettings(autoTranslate: true);
  account = '@other:fixture.test';
  check(
    await prefs.getTranslationCache('m', 'es') == null &&
        await prefs.getTranslationSettings() == null,
    'translation isolation',
  );
  account = null;
  check(await prefs.getTranslationSettings() == null, 'signed out');
  account = owner;
  check(
    await prefs.getTranslationCache('m', 'es') == 'fixture' &&
        (await prefs.getTranslationSettings())?['autoTranslate'] == true,
    'translation restore',
  );
  final requests = <http.Request>[];
  final api = matrix.MatrixApi(
    homeserver: Uri.parse('https://fixture.test'),
    accessToken: 'fixture',
    httpClient: MockClient((req) async {
      requests.add(req);
      return http.Response('{}', 200);
    }),
  );
  await api.reportEvent(room, r'$fixture', reason: 'Fraud');
  final report = requests.single;
  final body = jsonDecode(report.body) as Map;
  check(
    report.method == 'POST' &&
        report.url.pathSegments.last == r'$fixture' &&
        body.length == 1 &&
        body['reason'] == 'Fraud',
    'report scope',
  );
}
