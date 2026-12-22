// Disposable loopback homeserver only. No private keys or login tokens in results.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:matrix/matrix.dart' as m;
import 'package:n42_chat/src/core/encryption/token_device_session.dart';
import 'package:n42_chat/src/core/services/mini_app_security_service.dart';
import 'package:n42_chat/src/domain/entities/mini_app_entity.dart';

class _Invite extends m.AuthenticationData {
  _Invite(this.token, String? session)
    : super(type: 'm.login.registration_token', session: session);
  final String token;
  @override
  Map<String, dynamic> toJson() => {...super.toJson(), 'token': token};
}

String _random() {
  final random = Random.secure();
  return base64Url.encode(List.generate(24, (_) => random.nextInt(256)));
}

Future<void> runLoopbackChecks(Directory documents) async {
  final invite = (await File(
    '${documents.path}/chat-qa.invite',
  ).readAsString()).trim();
  if (invite.isEmpty) throw StateError('Missing disposable invite');
  final base = Uri.parse('http://127.0.0.1:18973');
  final username = 'sim${DateTime.now().microsecondsSinceEpoch}';
  final password = _random();
  final registration = m.MatrixApi(homeserver: base);
  Future<m.RegisterResponse> create(String username, String password) async {
    Future<m.RegisterResponse> register(String? session) =>
        registration.register(
          username: username,
          password: password,
          auth: _Invite(invite, session),
        );
    late m.RegisterResponse account;
    try {
      account = await register(null);
    } on m.MatrixException catch (e) {
      final session = e.raw['session'] as String?;
      if (session == null) rethrow;
      account = await register(session);
    }
    return account;
  }

  final account = await create(username, password);
  final api = m.MatrixApi(homeserver: base, accessToken: account.accessToken!);
  await validateFreshTokenDevice(api, account.userId, account.deviceId!);
  final room = await api.createRoom(preset: m.CreateRoomPreset.privateChat);
  final txn = _random();
  Future<String> send() => api.sendMessage(room, m.EventTypes.Message, txn, {
    'msgtype': 'm.text',
    'body': 'receipt fixture',
  });
  // A real socket closes only after the backend has acknowledged this PUT.
  final relay = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  final client = HttpClient();
  try {
    final receipt = relay.first.then((request) async {
      final socket = await request.response.detachSocket(writeHeaders: false);
      try {
        return await send();
      } finally {
        socket.destroy();
      }
    });
    final request = await client.put('127.0.0.1', relay.port, '/');
    try {
      await request.close();
      throw StateError('Unexpected receipt');
    } on IOException {
      // The client has no acknowledgement. Reconcile with the original txn ID.
    }
    final original = await receipt;
    if (await send() != original) throw StateError('Different event on retry');
    final events = await api.getRoomEvents(room, m.Direction.b, limit: 30);
    final messages = events.chunk.where((e) => e.type == m.EventTypes.Message);
    if (messages.length != 1 || messages.single.eventId != original) {
      throw StateError('History reconciliation failed');
    }
  } finally {
    client.close(force: true);
    await relay.close(force: true);
  }
  await api.logout();
  // The SDK drops the HTTP status when converting a Matrix error from JSON.
  final transport = HttpClient();
  try {
    final uri = base.replace(
      pathSegments: ['_matrix', 'client', 'v3', 'rooms', room, 'messages'],
      queryParameters: {'dir': 'b'},
    );
    final request = await transport.getUrl(uri);
    request.followRedirects = false;
    request.headers.set(
      HttpHeaders.authorizationHeader,
      'Bearer ${account.accessToken!}',
    );
    final response = await request.close();
    final data = jsonDecode(await utf8.decoder.bind(response).join()) as Map;
    if (response.statusCode != 401 ||
        data['errcode'] != 'M_UNKNOWN_TOKEN' ||
        data.containsKey('chunk')) {
      throw StateError('Revoked session not rejected');
    }
  } finally {
    transport.close(force: true);
  }
  final login = await registration.login(
    m.LoginType.mLoginPassword,
    identifier: m.AuthenticationUserIdentifier(user: username),
    password: password,
  );
  final fresh = m.MatrixApi(homeserver: base, accessToken: login.accessToken);
  try {
    await validateFreshTokenDevice(fresh, account.userId, login.deviceId);
    final history = await fresh.getRoomEvents(room, m.Direction.b);
    if (history.chunk.where((e) => e.type == m.EventTypes.Message).length !=
        1) {
      throw StateError('History missing after sign-in');
    }
    final second = await create(
      'guest${DateTime.now().microsecondsSinceEpoch}',
      _random(),
    );
    final guest = m.MatrixApi(
      homeserver: base,
      accessToken: second.accessToken!,
    );
    try {
      await _membership(fresh, guest, second.userId, room);
    } finally {
      await guest.logout();
    }
  } finally {
    await fresh.logout();
  }
}

Future<bool> checkSignedReentry(Directory documents) async {
  final app = BuiltInMiniApps.all.first;
  final record = File('${documents.path}/chat-qa.launch');
  MiniAppSecurityService service(String publicKey) => MiniAppSecurityService(
    config: MiniAppSecurityConfig(
      audience: 'sim-recovery',
      launchPublicKeys: {'fixture': publicKey},
    ),
  );
  final replay = await record.exists();
  if (replay) {
    final previous = jsonDecode(await record.readAsString()) as Map;
    final verifier = service(previous['publicKey'] as String);
    try {
      await verifier.authorizeLaunch(app, previous['url'] as String);
      throw StateError('Signed link replay accepted');
    } on MiniAppSecurityException catch (e) {
      if (e.message != 'This link has already been used.') rethrow;
    } finally {
      verifier.dispose();
    }
  }
  final key = await Ed25519().newKeyPair();
  final publicKey = base64Url.encode((await key.extractPublicKey()).bytes);
  final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
  final target = Uri.parse(app.url).resolve('/offer?item=1');
  final payload = utf8.encode(
    jsonEncode({
      'aud': 'sim-recovery',
      'appId': app.id,
      'target': target.toString(),
      'nonce': _random(),
      'iat': now,
      'exp': now + 300,
    }),
  );
  final signature = await Ed25519().sign(payload, keyPair: key);
  final envelope = jsonEncode({
    'keyId': 'fixture',
    'payload': base64Url.encode(payload),
    'signature': base64Url.encode(signature.bytes),
  });
  final link = target
      .replace(
        queryParameters: {
          ...target.queryParameters,
          'n42_launch': base64Url.encode(utf8.encode(envelope)),
        },
      )
      .toString();
  final verifier = service(publicKey);
  try {
    if (await verifier.authorizeLaunch(app, link) != target) {
      throw StateError('Wrong signed destination');
    }
    await record.writeAsString(
      jsonEncode({'publicKey': publicKey, 'url': link}),
      flush: true,
    );
  } finally {
    verifier.dispose();
  }
  return replay;
}

Future<void> _membership(
  m.MatrixApi host,
  m.MatrixApi guest,
  String user,
  String room,
) async {
  const state = 'm.room.history_visibility';
  await host.setRoomStateWithKey(room, state, '', {
    'history_visibility': 'joined',
  });
  final readback = await host.getRoomStateWithKey(room, state, '');
  if (readback['history_visibility'] != 'joined') {
    throw StateError('Visibility not applied');
  }
  Future<String> marker() => host.sendMessage(
    room,
    m.EventTypes.Message,
    _random(),
    {'msgtype': 'm.text', 'body': 'visibility fixture'},
  );
  final before = await marker();
  await host.inviteUser(room, user);
  await guest.joinRoomById(room);
  final during = await marker();
  final history = await guest.getRoomEvents(room, m.Direction.b, limit: 50);
  if (!history.chunk.any((e) => e.eventId == during)) {
    throw StateError('Joined message missing');
  }
  if (history.chunk.any((e) => e.eventId == before)) {
    throw StateError('Prejoin history visible');
  }
  await guest.leaveRoom(room);
  final after = await marker();
  try {
    await guest.getOneRoomEvent(room, after);
    throw StateError('Postleave event visible');
  } on m.MatrixException catch (error) {
    if (!{'M_FORBIDDEN', 'M_NOT_FOUND'}.contains(error.raw['errcode'])) rethrow;
  }
}
