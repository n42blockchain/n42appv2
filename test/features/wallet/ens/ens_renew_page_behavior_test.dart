import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_renew_page.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_search_page.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_home_page.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../helpers/widget_test_helpers.dart';

class _EnsHttpOverrides extends HttpOverrides {
  _EnsHttpOverrides(this.respond);

  Map<String, dynamic> Function(String method, Uri uri) respond;

  /// Holds back the answer of a request until the test lets it go.
  Future<void>? Function(Uri uri)? delay;
  final requests = <(String, Uri, String)>[];

  @override
  HttpClient createHttpClient(SecurityContext? context) => _EnsHttpClient(this);
}

class _EnsHttpClient implements HttpClient {
  _EnsHttpClient(this.overrides);

  final _EnsHttpOverrides overrides;

  @override
  Duration? connectionTimeout;

  @override
  set badCertificateCallback(
    bool Function(X509Certificate certificate, String host, int port)? callback,
  ) {}

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async {
    return _EnsHttpRequest(method, url, overrides);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _EnsHttpRequest implements HttpClientRequest {
  _EnsHttpRequest(this.method, this.uri, this.overrides);

  @override
  final String method;
  @override
  final Uri uri;
  final _EnsHttpOverrides overrides;
  final BytesBuilder _body = BytesBuilder();
  final _EnsHttpHeaders _headers = _EnsHttpHeaders();

  @override
  HttpHeaders get headers => _headers;

  @override
  set followRedirects(bool value) {}

  @override
  set maxRedirects(int value) {}

  @override
  set persistentConnection(bool value) {}

  @override
  void add(List<int> data) => _body.add(data);

  @override
  Future<HttpClientResponse> close() async {
    overrides.requests.add((method, uri, utf8.decode(_body.takeBytes())));
    await overrides.delay?.call(uri);
    return _EnsHttpResponse(
      utf8.encode(jsonEncode(overrides.respond(method, uri))),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _EnsHttpResponse extends Stream<List<int>> implements HttpClientResponse {
  _EnsHttpResponse(this.body);

  final List<int> body;

  @override
  int get statusCode => HttpStatus.ok;

  @override
  String get reasonPhrase => 'OK';

  @override
  HttpHeaders get headers => _EnsHttpHeaders(body.length);

  @override
  bool get isRedirect => false;

  @override
  List<RedirectInfo> get redirects => const [];

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => Stream<List<int>>.value(body).listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _EnsHttpHeaders implements HttpHeaders {
  _EnsHttpHeaders([this._contentLength]);

  final int? _contentLength;

  @override
  int get contentLength => _contentLength ?? -1;

  @override
  void forEach(void Function(String name, List<String> values) action) {
    if (_contentLength case final length?) {
      action(HttpHeaders.contentLengthHeader, ['$length']);
    }
    action(HttpHeaders.contentTypeHeader, ['application/json']);
  }

  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _ownedEns = OwnedEns(
  name: 'n42.eth',
  ownerAddress: '0x0000000000000000000000000000000000000001',
  expiresAt: DateTime.utc(2030, 1, 1),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final previousHttpOverrides = HttpOverrides.current;
  late _EnsHttpOverrides httpOverrides;

  setUpAll(() {
    httpOverrides = _EnsHttpOverrides((method, uri) {
      if (uri.path.endsWith('/v1/ens/price')) {
        return {
          'code': 200,
          'data': {
            'basePrice': 0,
            'annualPrice': 0.01,
            'totalPrice': 0.01,
            'years': int.tryParse(uri.queryParameters['years'] ?? '') ?? 1,
            'nameLength': 3,
            'updatedAt': '2026-10-02T00:00:00Z',
          },
        };
      }
      return {'code': 503, 'msg': 'Renewal rejected by test server'};
    });
    HttpOverrides.global = httpOverrides;
  });

  setUp(() {
    httpOverrides.requests.clear();
    httpOverrides.delay = null;
    httpOverrides.respond = (method, uri) {
      if (uri.path.endsWith('/v1/ens/price')) {
        return {
          'code': 200,
          'data': {
            'basePrice': 0,
            'annualPrice': 0.01,
            'totalPrice': 0.01,
            'years': int.tryParse(uri.queryParameters['years'] ?? '') ?? 1,
            'nameLength': 3,
            'updatedAt': '2026-10-02T00:00:00Z',
          },
        };
      }
      return {'code': 503, 'msg': 'Renewal rejected by test server'};
    };
  });

  tearDownAll(() {
    HttpOverrides.global = previousHttpOverrides;
  });

  Future<void> pumpRenewPage(WidgetTester tester) async {
    await tester.pumpWidget(
      wrapForTest(
        EnsRenewPage(
          ownedEns: _ownedEns,
          walletAddress: '0x0000000000000000000000000000000000000001',
        ),
      ),
    );
  }

  test(
    'bad index evidence cannot become an empty list or a fake expiry',
    () async {
      final api = EnsRegistrationService();
      httpOverrides.respond = (_, _) => {
        'code': 200,
        'data': [
          {'name': 'alice.eth', 'ownerAddress': _ownedEns.ownerAddress},
        ],
      };
      expect((await api.getOwnedNames(_ownedEns.ownerAddress)).error, isTrue);
      httpOverrides.respond = (_, _) => {'code': 200, 'data': null};
      expect((await api.getSubdomains('alice.eth')).error, isTrue);
    },
  );

  testWidgets(
    'mainnet search opens only the canonical registration URL without submitting a secret',
    (tester) async {
      InAppBrowser.registerPageBuilder((url) => Scaffold(body: Text(url)));
      addTearDown(InAppBrowser.reset);
      httpOverrides.respond = (method, uri) {
        if (uri.path.endsWith('/available')) {
          return {
            'code': 200,
            'data': {'available': true},
          };
        }
        return {
          'code': 200,
          'data': {
            'currency': 'USDC',
            'baseUnits': '8000021',
            'premiumUnits': '0',
            'totalUnits': '8000021',
            'years': 1,
            'nameLength': 5,
            'decimals': 6,
          },
        };
      };
      await tester.pumpWidget(
        wrapForTest(EnsSearchPage(walletAddress: _ownedEns.ownerAddress)),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Alice.eth');
      await tester.pump(const Duration(milliseconds: 510));
      await tester.pumpAndSettle();
      expect(find.text('8.000021 USDC'), findsWidgets);
      final register = find.text(S.current.g_key_ens_register_now);
      await tester.ensureVisible(register);
      await tester.tap(register);
      await tester.pumpAndSettle();
      expect(
        find.text('https://app.ens.domains/register/alice.eth'),
        findsOneWidget,
      );
      expect(
        httpOverrides.requests.every(
          (r) => r.$1 == 'GET' && r.$2.path.startsWith('/proxy/v1/ens/'),
        ),
        isTrue,
      );
    },
  );

  testWidgets(
    'owned list loads through the index and opens the indexed profile',
    (tester) async {
      InAppBrowser.registerPageBuilder((url) => Scaffold(body: Text(url)));
      addTearDown(InAppBrowser.reset);
      httpOverrides.respond = (method, uri) => {
        'code': 200,
        'data': [
          {
            'name': 'alice.eth',
            'ownerAddress': _ownedEns.ownerAddress,
            'expiresAt': 2000000000000,
          },
        ],
      };
      await tester.pumpWidget(
        wrapForTest(EnsHomePage(walletAddress: _ownedEns.ownerAddress)),
      );
      await tester.pumpAndSettle();
      expect(httpOverrides.requests.single.$2.path, '/proxy/v1/ens/owned');
      await tester.ensureVisible(find.text('alice.eth'));
      await tester.tap(find.text('alice.eth'));
      await tester.pumpAndSettle();
      expect(find.text('https://app.ens.domains/alice.eth'), findsOneWidget);
    },
  );

  testWidgets('loads price and refreshes it when the renewal term changes', (
    tester,
  ) async {
    await pumpRenewPage(tester);

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.text('0.0100 ETH'), findsNWidgets(2));
    expect(
      httpOverrides.requests.map(
        (request) => request.$2.queryParameters['years'],
      ),
      ['1'],
    );

    await tester.tap(find.textContaining('+2'));
    await tester.pumpAndSettle();

    expect(
      httpOverrides.requests.map(
        (request) => request.$2.queryParameters['years'],
      ),
      ['1', '2'],
    );
    expect(find.text('0.0200 ETH'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'price error keeps renewal disabled and selecting a term retries',
    (tester) async {
      var priceAttempts = 0;
      httpOverrides.respond = (method, uri) {
        if (uri.path.endsWith('/v1/ens/price')) {
          priceAttempts++;
          if (priceAttempts == 1) return {'code': 503, 'msg': 'Unavailable'};
          return {
            'code': 200,
            'data': {
              'basePrice': 0,
              'annualPrice': 0.01,
              'totalPrice': 0.02,
              'years': 2,
              'nameLength': 3,
            },
          };
        }
        return {'code': 503, 'msg': 'Renewal rejected by test server'};
      };

      await pumpRenewPage(tester);
      await tester.pumpAndSettle();

      final renewButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, S.current.g_key_ens_confirm_renew),
      );
      expect(renewButton.onPressed, isNull);
      expect(find.byType(CircularProgressIndicator), findsNothing);

      await tester.tap(find.textContaining('+2'));
      await tester.pumpAndSettle();

      final retriedRenewButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, S.current.g_key_ens_confirm_renew),
      );
      expect(retriedRenewButton.onPressed, isNotNull);
      expect(priceAttempts, 2);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a late price for another term never enables the renewal', (
    tester,
  ) async {
    final slow = Completer<void>();
    final two = Completer<void>();
    await pumpRenewPage(tester);
    await tester.pumpAndSettle();
    FilledButton renew() => tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, S.current.g_key_ens_confirm_renew),
    );
    expect(renew().onPressed, isNotNull);

    httpOverrides.delay = (uri) => switch (uri.queryParameters['years']) {
      '5' => slow.future,
      '2' => two.future,
      _ => null,
    };
    await tester.tap(find.textContaining('+5'));
    await tester.pump();
    // The one-year price must not confirm a five-year renewal.
    expect(renew().onPressed, isNull);

    await tester.tap(find.textContaining('+2'));
    await tester.pump();
    two.complete();
    await tester.pumpAndSettle();
    expect(find.textContaining('x 2'), findsOneWidget);
    slow.complete();
    await tester.pumpAndSettle();
    expect(find.textContaining('x 2'), findsOneWidget);
    expect(find.textContaining('x 5'), findsNothing);
  });

  testWidgets('a failed price explains itself and can be retried', (
    tester,
  ) async {
    final respond = httpOverrides.respond;
    httpOverrides.respond = (_, _) => {'code': 503, 'msg': 'Unavailable'};
    await pumpRenewPage(tester);
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_ui_ens_price_failed), findsOneWidget);

    httpOverrides.respond = respond;
    await tester.ensureVisible(find.text(S.current.g_swap_key_6));
    await tester.tap(find.text(S.current.g_swap_key_6));
    await tester.pumpAndSettle();
    expect(find.textContaining('x 1'), findsOneWidget);
  });

  testWidgets('renew action reports transport failure without leaving page', (
    tester,
  ) async {
    await pumpRenewPage(tester);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text(S.current.g_key_ens_confirm_renew));
    await tester.tap(find.text(S.current.g_key_ens_confirm_renew));
    await tester.pumpAndSettle();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.byType(EnsRenewPage), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
