import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:n42_wallet/features/browser/models/browser_collection_model.dart';
import 'package:n42_wallet/features/browser/provider/browser_provider.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

import '../../helpers/browser_platform_fake.dart';

class _Wallet extends Fake implements LegacyWalletActionProviderAdapter {
  @override
  List<CoinModel> coinModels = [];
  @override
  int walletIndex = 0;
}

class _BrowserApi extends Fake implements BrowserApi {
  @override
  Future<int> insertBrowserHistory(String url, {String? title}) async => 1;
  @override
  Future<List<BrowserCollectionModel>> selectBrowserCollectionUrl(
    String url,
  ) async => [];
}

class _Provider extends BrowserProvider {
  @override
  BrowserApi get browserApi => _BrowserApi();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const address = '0x1111111111111111111111111111111111111111';
  final wallet = _Wallet();
  late BrowserPlatformFake platform;
  late _Provider provider;
  WebViewPlatform? previousPlatform;

  setUpAll(() => globalWapAdapter = wallet);
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    wallet.walletIndex = 0;
    wallet.coinModels = [
      CoinModel()
        ..address = address
        ..coin = {
          'coinType': 'ETH',
          'blockchainType': 'Ethereum',
          'chainId': 1,
        },
    ];
    previousPlatform = WebViewPlatform.instance;
    platform = BrowserPlatformFake();
    WebViewPlatform.instance = platform;
    provider = _Provider()..browserInit();
    await Future<void>.delayed(Duration.zero);
  });
  tearDown(() {
    provider.dispose();
    WebViewPlatform.instance = previousPlatform ?? BrowserPlatformFake();
  });

  Future<void> flush() => Future<void>.delayed(Duration.zero);

  Future<BrowserControllerFake> tab(String url) async {
    provider.wListAdd(url: url);
    await flush();
    return platform.controllers.last;
  }

  Future<void> message(
    BrowserControllerFake controller,
    String method, {
    int id = 7,
    List<dynamic> params = const [],
  }) async {
    controller.channels['N42Wallet']!.onMessageReceived(
      JavaScriptMessage(
        message: jsonEncode({'id': id, 'method': method, 'params': params}),
      ),
    );
    await flush();
  }

  (dynamic, dynamic) response(BrowserControllerFake controller) {
    final script = controller.scripts.lastWhere((s) => s.contains('._n42Cb('));
    final args = jsonDecode(
      '[${script.substring(script.indexOf('._n42Cb(') + 8, script.length - 1)}]',
    ) as List;
    return (
      args[1] == null ? null : jsonDecode(args[1] as String),
      args[2] == null ? null : jsonDecode(args[2] as String),
    );
  }

  test('auto-connect only skips the prompt for verified DApps', () async {
    final sp = SPUtil();
    await sp.setBrowserSetting({'connectDApp': true});
    await provider.getBrowserSetting();

    var prompts = 0;
    provider.onSigningRequest =
        ({required origin, required method, required details}) async {
          prompts++;
          return true;
        };

    final verified = await tab('https://app.uniswap.org');
    await message(verified, 'eth_requestAccounts');
    expect(response(verified).$1, [address]);
    expect(prompts, 0);

    final unknown = await tab('https://one.example.test');
    await message(unknown, 'eth_requestAccounts');
    expect(response(unknown).$1, [address]);
    expect(prompts, 1);
  });

  test('revoke all during startup also clears persisted connections', () async {
    await SPUtil().setBrowserConnectedDApps({
      'https://one.example.test': [address],
    });
    final reopening = _Provider();
    addTearDown(reopening.dispose);
    await reopening.revokeAllDAppConnections();
    await flush();
    expect(reopening.connectedDApps, isEmpty);
    expect(await SPUtil().getBrowserConnectedDApps(), isEmpty);
  });

  test('provider revocation clears every tab of the same origin', () async {
    final first = await tab('https://one.example.test');
    final second = await tab('https://one.example.test/other');
    final unrelated = await tab('https://two.example.test');
    provider.onSigningRequest = ({
      required origin,
      required method,
      required details,
    }) async => true;
    await message(first, 'eth_requestAccounts');
    expect(response(first).$1, [address]);
    await message(
      first,
      'wallet_revokePermissions',
      params: [
        {'eth_accounts': {}},
      ],
    );
    const clear = 'window.ethereum && window.ethereum._n42SetAccounts([])';
    expect(first.scripts, contains(clear));
    expect(second.scripts, contains(clear));
    expect(unrelated.scripts, isNot(contains(clear)));
    expect(provider.connectedDApps, isEmpty);
    expect(await SPUtil().getBrowserConnectedDApps(), isEmpty);
  });

  test('approved connections persist across provider instances', () async {
    final controller = await tab('https://one.example.test');
    provider.onSigningRequest = ({
      required origin,
      required method,
      required details,
    }) async => true;
    await message(controller, 'eth_requestAccounts');
    expect(response(controller).$1, [address]);

    final reopened = _Provider()..browserInit();
    addTearDown(reopened.dispose);
    await Future<void>.delayed(Duration.zero);
    expect(reopened.connectedDApps.keys, contains('https://one.example.test'));
  });

  test(
    'revoking an origin clears open tabs and requires approval again',
    () async {
      final controller = await tab('https://one.example.test');
      var prompts = 0;
      provider.onSigningRequest =
          ({required origin, required method, required details}) async {
            prompts++;
            return true;
          };
      await message(controller, 'eth_requestAccounts');
      expect(prompts, 1);

      await provider.revokeDAppConnection('https://one.example.test');
      expect(provider.connectedDApps, isEmpty);
      expect(
        controller.scripts,
        contains('window.ethereum && window.ethereum._n42SetAccounts([])'),
      );

      await message(controller, 'eth_accounts', id: 8);
      expect(response(controller).$1, isEmpty);
      await message(controller, 'eth_requestAccounts', id: 9);
      expect(response(controller).$1, [address]);
      expect(prompts, 2);
    },
  );
}
