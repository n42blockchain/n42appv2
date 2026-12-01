// DAppRequestHandler 安全逻辑单元测试
//
// 覆盖范围：
// - 账户/链信息只读方法（eth_accounts / eth_chainId / net_version 等）
// - wallet_switchEthereumChain 的参数校验与链切换（含 isTest 走 chainId_test）
// - 签名类方法的安全闸门：eth_sign 全拒、地址不匹配拒绝、未审批默认拒绝(4001)
// - 未知方法拒绝（-32601，不盲目转发）
//
// Approved flows use fixture keys and a loopback RPC server; no real wallet or
// external network is used. Other cases stop at the approval/validation gates.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/providers/service_providers.dart';
import 'package:n42_wallet/features/browser/handler/dapp_request_handler.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/main.dart' as app;
import 'package:n42_wallet/shared/domain/services/wallet_service_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web3dart/web3dart.dart' as web3;
import 'package:wallet/wallet.dart' as wallet;

class _Secrets extends Fake implements IWalletService {
  Future<String?> Function() readKey = () async => null;

  @override
  Future<String?> getPrivateKeyForWallet(int walletIndex) => readKey();
}

/// 钱包当前地址（混合大小写，用于验证地址比较不区分大小写）
const kWalletAddress = '0x1234567890AbcdEF1234567890aBcdef12345678';

/// 另一个地址，模拟 DApp 冒名声明的地址
const kOtherAddress = '0x9999999999999999999999999999999999999999';

/// 构造一个假的 EVM CoinModel（CoinModel 无参构造 + 公开字段直接赋值）
CoinModel makeEthModel({
  int chainId = 1,
  int? chainIdTest,
  bool isTest = false,
  String address = kWalletAddress,
}) {
  final cm = CoinModel();
  cm.coin = {'chainId': chainId, 'chainId_test': ?chainIdTest};
  cm.isTest = isTest;
  cm.address = address;
  return cm;
}

/// 匹配以 Map 形式抛出的 JSON-RPC 错误（{'code': x, 'message': y}）
Matcher throwsRpcError(int code) =>
    throwsA(isA<Map>().having((m) => m['code'], 'code', code));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('approved signing', () {
    late DAppRequestHandler handler;
    late _Secrets secrets;
    HttpOverrides? previousHttpOverrides;
    final key = web3.EthPrivateKey.fromHex('1'.padLeft(64, '0'));
    final signer = key.address.eip55With0x;
    setUp(() {
      previousHttpOverrides = HttpOverrides.current;
      HttpOverrides.global = null;
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({});
      secrets = _Secrets()..readKey = () async => base64Encode(key.privateKey);
      app.globalProviderContainer = ProviderContainer(
        overrides: [walletServiceProvider.overrideWithValue(secrets)],
      );
      handler =
          DAppRequestHandler(
              ethCoinModels: [
                makeEthModel(chainId: 137, address: signer)
                  ..coin['service'] = 'http://127.0.0.1:1',
              ],
            )
            ..onSigningRequest = ({
              required origin,
              required method,
              required details,
            }) async => true;
    });
    tearDown(() {
      handler.dispose();
      app.globalProviderContainer.dispose();
      HttpOverrides.global = previousHttpOverrides;
    });

    test(
      'batch receipts stay on the original RPC and are scoped by origin',
      () async {
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        addTearDown(() => server.close(force: true));
        handler.ethCoinModels.single.coin['service'] =
            'http://127.0.0.1:${server.port}';
        final sent = <String>[];
        server.listen((request) async {
          final body =
              jsonDecode(await utf8.decoder.bind(request).join()) as Map;
          final params = body['params'] as List;
          final Object? result;
          switch (body['method']) {
            case 'eth_sendRawTransaction':
              final hash = web3.bytesToHex(
                web3.keccak256(web3.hexToBytes(params.single)),
                include0x: true,
              );
              sent.add(hash);
              result = hash;
            case 'eth_getTransactionReceipt':
              result = {'status': '0x1', 'transactionHash': params.single};
            case 'eth_getTransactionCount':
              result = '0x${sent.length}';
            case 'eth_estimateGas':
              result = '0x5208';
            default:
              result = '0x1';
          }
          request.response.write(
            jsonEncode({'jsonrpc': '2.0', 'id': body['id'], 'result': result}),
          );
          await request.response.close();
        });
        const origin = 'https://first.example';
        final response = await handler.handleRequest('wallet_sendCalls', [
          {
            'version': '2.0.0',
            'chainId': '0x89',
            'atomicRequired': false,
            'calls': [
              {'to': kOtherAddress, 'value': '0x1'},
              {'to': kOtherAddress, 'value': '0x2'},
            ],
          },
        ], origin: origin);
        expect(sent.toSet(), hasLength(2));
        final params = [response['id']];
        handler.ethCoinModels.single.coin['service'] = 'http://127.0.0.1:1';
        final status = await handler.handleRequest(
          'wallet_getCallsStatus',
          params,
          origin: origin,
        );
        expect(status['status'], 200);
        expect(
          (status['receipts'] as List).map((r) => r['transactionHash']),
          sent,
        );
        await expectLater(
          handler.handleRequest(
            'wallet_getCallsStatus',
            params,
            origin: 'https://other.example',
          ),
          throwsRpcError(5730),
        );
      },
    );

    test('a definite RPC rejection does not leave a pending batch', () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      handler.ethCoinModels.single.coin['service'] =
          'http://127.0.0.1:${server.port}';
      server.listen((request) async {
        final body = jsonDecode(await utf8.decoder.bind(request).join()) as Map;
        request.response.write(
          jsonEncode({
            'jsonrpc': '2.0',
            'id': body['id'],
            if (body['method'] == 'eth_sendRawTransaction')
              'error': {
                'code': -32000,
                'message': 'insufficient funds for gas * price + value',
              }
            else
              'result': '0x5208',
          }),
        );
        await request.response.close();
      });
      const id = '0x1234';
      await expectLater(
        handler.handleRequest('wallet_sendCalls', [
          {
            'id': id,
            'version': '2.0.0',
            'chainId': '0x89',
            'atomicRequired': false,
            'calls': [
              {'to': kOtherAddress},
            ],
          },
        ]),
        throwsA(anything),
      );
      await expectLater(
        handler.handleRequest('wallet_getCallsStatus', [id]),
        throwsRpcError(5730),
      );
    });

    test('SIWE origin mismatch stops before approval', () async {
      final text =
          'app.example wants you to sign in with your Ethereum account:\n$signer\n\n'
          'URI: https://app.example\nVersion: 1\nChain ID: 137\nNonce: 12345678\nIssued At: 2026-12-01T00:00:00Z';
      var approvals = 0;
      handler.onSigningRequest =
          ({required origin, required method, required details}) async {
            approvals++;
            return true;
          };
      await expectLater(
        handler.handleRequest('personal_sign', [
          web3.bytesToHex(utf8.encode(text), include0x: true),
          signer,
        ], origin: 'https://app.example:8443'),
        throwsRpcError(4001),
      );
      expect(approvals, 0);
    });

    test('personal signing succeeds for the approved account', () async {
      final result = await handler.handleRequest('personal_sign', [
        '0x6869',
        signer,
      ]);
      expect(
        result,
        web3.bytesToHex(
          key.signPersonalMessageToUint8List(web3.hexToBytes('6869')),
          include0x: true,
        ),
      );
    });

    test(
      'rejects a private key that does not match the approved address',
      () async {
        secrets.readKey = () async => base64Encode(
          web3.EthPrivateKey.fromHex('2'.padLeft(64, '0')).privateKey,
        );
        await expectLater(
          handler.handleRequest('personal_sign', ['0x6869', signer]),
          throwsRpcError(4001),
        );
      },
    );

    test(
      'rechecks request validity after asynchronous key retrieval',
      () async {
        final keyRead = Completer<String?>();
        final reading = Completer<void>();
        secrets.readKey = () {
          reading.complete();
          return keyRead.future;
        };
        var active = true;
        final request = handler.handleRequest('personal_sign', [
          '0x6869',
          signer,
        ], isRequestActive: () => active);
        final rejected = expectLater(request, throwsRpcError(4001));
        await reading.future;
        active = false;
        keyRead.complete(base64Encode(key.privateKey));
        await rejected;
      },
    );

    test('transaction signature uses the selected chain ID', () async {
      final result = await handler.handleRequest('eth_signTransaction', [
        <String, dynamic>{
          'from': signer,
          'to': kOtherAddress,
          'value': '0x1',
          'nonce': '0x0',
          'gas': '0x5208',
          'gasPrice': '0x1',
        },
      ]);
      final expected = web3.signTransactionRaw(
        web3.Transaction(
          from: key.address,
          to: wallet.EthereumAddress.fromHex(kOtherAddress),
          value: wallet.EtherAmount.inWei(BigInt.one),
          nonce: 0,
          maxGas: 21000,
          gasPrice: wallet.EtherAmount.inWei(BigInt.one),
          data: Uint8List(0),
        ),
        key,
        chainId: 137,
      );
      expect(result, web3.bytesToHex(expected, include0x: true));
    });

    for (final expires in [false, true]) {
      test(
        'transaction broadcast ${expires ? 'stops' : 'succeeds'} after nonce lookup',
        () async {
          final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
          addTearDown(() => server.close(force: true));
          handler.ethCoinModels.single.coin['service'] =
              'http://127.0.0.1:${server.port}';
          final nonceRequested = Completer<void>();
          final releaseNonce = Completer<void>();
          final methods = <String>[];
          server.listen((request) async {
            final body =
                jsonDecode(await utf8.decoder.bind(request).join()) as Map;
            methods.add(body['method'] as String);
            if (body['method'] == 'eth_getTransactionCount') {
              nonceRequested.complete();
              await releaseNonce.future;
            }
            request.response.headers.contentType = ContentType.json;
            request.response.write(
              jsonEncode({
                'jsonrpc': '2.0',
                'id': body['id'],
                'result': body['method'] == 'eth_getTransactionCount'
                    ? '0x0'
                    : '0xtesthash',
              }),
            );
            await request.response.close();
          });
          var active = true;
          final result = handler.handleRequest('eth_sendTransaction', [
            <String, dynamic>{
              'from': signer,
              'to': kOtherAddress,
              'value': '0x1',
              'gas': '0x5208',
              'gasPrice': '0x1',
            },
          ], isRequestActive: () => active);
          final checked = expires
              ? expectLater(result, throwsRpcError(4001))
              : expectLater(result, completion('0xtesthash'));
          await nonceRequested.future.timeout(const Duration(seconds: 5));
          active = !expires;
          releaseNonce.complete();
          await checked;
          expect(methods, [
            'eth_getTransactionCount',
            if (!expires) 'eth_sendRawTransaction',
          ]);
        },
      );
    }
  });

  group('pending signing requests', () {
    final methods = <String, List<dynamic>>{
      'personal_sign': ['0x6869', kWalletAddress],
      'eth_signTypedData_v4': [kWalletAddress, '{}'],
      'eth_sendTransaction': [
        <String, dynamic>{'from': kWalletAddress},
      ],
      'eth_signTransaction': [
        <String, dynamic>{'from': kWalletAddress},
      ],
    };
    for (final entry in methods.entries) {
      test(
        '${entry.key} stops before key access when its page expires',
        () async {
          final handler = DAppRequestHandler(ethCoinModels: [makeEthModel()]);
          addTearDown(handler.dispose);
          var active = true;
          handler.onSigningRequest =
              ({required origin, required method, required details}) async {
                active = false;
                return true;
              };
          await expectLater(
            handler.handleRequest(
              entry.key,
              entry.value,
              isRequestActive: () => active,
            ),
            throwsRpcError(4001),
          );
        },
      );
      for (final change in ['chain', 'chain round trip', 'address']) {
        test(
          '${entry.key} rejects after $change changes during approval',
          () async {
            final model = makeEthModel();
            final handler = DAppRequestHandler(
              ethCoinModels: [model, makeEthModel(chainId: 137)],
            );
            addTearDown(handler.dispose);
            final approval = Completer<bool>();
            handler.onSigningRequest = ({
              required origin,
              required method,
              required details,
            }) => approval.future;
            final request = handler.handleRequest(entry.key, entry.value);
            final rejected = expectLater(request, throwsRpcError(4001));
            if (change == 'address') {
              model.address = kOtherAddress;
            } else {
              await handler.handleRequest('wallet_switchEthereumChain', [
                {'chainId': '0x89'},
              ]);
              if (change == 'chain round trip') {
                await handler.handleRequest('wallet_switchEthereumChain', [
                  {'chainId': '0x1'},
                ]);
              }
            }
            approval.complete(true);
            await rejected;
          },
        );
      }
    }
  });

  group('账户与链信息只读方法', () {
    late DAppRequestHandler handler;

    setUp(() {
      handler = DAppRequestHandler(ethCoinModels: [makeEthModel(chainId: 1)]);
    });

    test('eth_accounts 返回当前钱包地址列表', () async {
      final result = await handler.handleRequest('eth_accounts', []);
      expect(result, [kWalletAddress]);
    });

    test('eth_requestAccounts 返回当前钱包地址列表', () async {
      final result = await handler.handleRequest('eth_requestAccounts', []);
      expect(result, [kWalletAddress]);
    });

    test('eth_chainId 返回十六进制链 ID 0x1', () async {
      final result = await handler.handleRequest('eth_chainId', []);
      expect(result, '0x1');
    });

    test('net_version 返回十进制链 ID 字符串 "1"', () async {
      final result = await handler.handleRequest('net_version', []);
      expect(result, '1');
    });

    test('eth_coinbase 返回当前钱包地址', () async {
      final result = await handler.handleRequest('eth_coinbase', []);
      expect(result, kWalletAddress);
    });
  });

  group('ethCoinModels 为空时的兜底行为', () {
    late DAppRequestHandler handler;

    setUp(() {
      handler = DAppRequestHandler(ethCoinModels: []);
    });

    test('chainIdHex 兜底为 0x1', () {
      expect(handler.chainIdHex, '0x1');
    });

    test('address 兜底为空字符串', () {
      expect(handler.address, '');
    });

    test('eth_accounts 返回 [""]（空地址）', () async {
      final result = await handler.handleRequest('eth_accounts', []);
      expect(result, ['']);
    });

    test('net_version 兜底为 "1"', () async {
      final result = await handler.handleRequest('net_version', []);
      expect(result, '1');
    });
  });

  group('wallet_switchEthereumChain 链切换', () {
    late DAppRequestHandler handler;

    setUp(() {
      // 三条链：ETH 主网 / Polygon / Sepolia（isTest，走 chainId_test）
      handler = DAppRequestHandler(
        ethCoinModels: [
          makeEthModel(chainId: 1),
          makeEthModel(chainId: 137),
          makeEthModel(chainId: 1, chainIdTest: 11155111, isTest: true),
        ],
      );
    });

    test('命中已知链后 selectedChainIndex 与 chainIdHex 变化，返回 null', () async {
      expect(handler.selectedChainIndex, 0);
      final result = await handler.handleRequest('wallet_switchEthereumChain', [
        {'chainId': '0x89'}, // 137
      ]);
      expect(result, isNull); // EIP-3326：成功返回 null
      expect(handler.selectedChainIndex, 1);
      expect(handler.chainIdHex, '0x89');
    });

    test('isTest=true 的链按 chainId_test 匹配（Sepolia 0xaa36a7）', () async {
      await handler.handleRequest('wallet_switchEthereumChain', [
        {'chainId': '0xaa36a7'}, // 11155111
      ]);
      expect(handler.selectedChainIndex, 2);
      expect(handler.chainIdHex, '0xaa36a7');
    });

    test('isTest=true 的链不响应其主网 chainId', () async {
      // 只保留 isTest 模型：它的 coin['chainId']=1，但匹配时应取 chainId_test，
      // 因此请求 0x1 不应命中，而是抛 4902
      final testOnly = DAppRequestHandler(
        ethCoinModels: [
          makeEthModel(chainId: 1, chainIdTest: 11155111, isTest: true),
        ],
      );
      expect(
        () => testOnly.handleRequest('wallet_switchEthereumChain', [
          {'chainId': '0x1'},
        ]),
        throwsRpcError(4902),
      );
    });

    test('参数非 Map 抛 -32602', () {
      expect(
        () => handler.handleRequest('wallet_switchEthereumChain', ['0x89']),
        throwsRpcError(-32602),
      );
    });

    test('chainId 非 String（数字）抛 -32602', () {
      expect(
        () => handler.handleRequest('wallet_switchEthereumChain', [
          {'chainId': 137},
        ]),
        throwsRpcError(-32602),
      );
    });

    test('chainId 非法 hex 抛 -32602', () {
      expect(
        () => handler.handleRequest('wallet_switchEthereumChain', [
          {'chainId': '0xzz'},
        ]),
        throwsRpcError(-32602),
      );
    });

    test('未知链抛 4902，selectedChainIndex 不变', () async {
      expect(
        () => handler.handleRequest('wallet_switchEthereumChain', [
          {'chainId': '0x2710'}, // 10000，不在列表
        ]),
        throwsRpcError(4902),
      );
      expect(handler.selectedChainIndex, 0);
    });

    test('大写前缀 0X89 与 0x89 等效（EIP-1193 hex quantity 大小写不敏感）', () async {
      // 修复后：剥前缀大小写不敏感，'0X89' 与 '0x89' 都解析为 137
      final result = await handler.handleRequest('wallet_switchEthereumChain', [
        {'chainId': '0X89'},
      ]);
      expect(result, isNull); // EIP-3326：成功返回 null
      expect(handler.selectedChainIndex, 1);
      expect(handler.chainIdHex, '0x89');
    });

    test('空 params 抛 -32602（invalid params，而非裸字符串→-32603）', () {
      expect(
        () => handler.handleRequest('wallet_switchEthereumChain', []),
        throwsRpcError(-32602),
      );
    });

    test('wallet_addEthereumChain 已知链等价于切换，未知链校验参数', () async {
      final result = await handler.handleRequest('wallet_addEthereumChain', [
        {'chainId': '0x89'},
      ]);
      expect(result, isNull);
      expect(handler.selectedChainIndex, 1);
      expect(handler.takeChainToSwitchAfterAdd(), isNull);

      // EIP-3085: an unknown chain must come with valid metadata before the
      // user is even asked.
      Map<String, dynamic> chain({
        String name = 'Foo Chain',
        String symbol = 'FOO',
        Object decimals = 18,
        List<String> rpcUrls = const ['https://rpc.foo.example'],
      }) => {
        'chainId': '0xdeadbeef',
        'chainName': name,
        'nativeCurrency': {'symbol': symbol, 'decimals': decimals},
        'rpcUrls': rpcUrls,
      };
      for (final bad in [
        {'chainId': '0xdeadbeef'},
        chain(name: ''),
        chain(symbol: 'BAD SYMBOL'),
        chain(decimals: 6),
        chain(rpcUrls: const ['http://rpc.foo.example']),
        chain(rpcUrls: const []),
      ]) {
        expect(
          () => handler.handleRequest('wallet_addEthereumChain', [bad]),
          throwsRpcError(-32602),
          reason: '$bad',
        );
      }
    });
  });

  group('EIP-5792 wallet_sendCalls', () {
    late DAppRequestHandler handler;
    setUp(() {
      handler = DAppRequestHandler(
        ethCoinModels: [
          makeEthModel()..coin['service'] = 'http://127.0.0.1:1',
          makeEthModel(chainId: 10),
        ],
      );
    });

    Map<String, dynamic> bundle({
      String chainId = '0x1',
      bool atomicRequired = false,
      int calls = 1,
      Map<String, dynamic>? capabilities,
    }) => {
      'version': '2.0.0',
      'from': kWalletAddress,
      'chainId': chainId,
      'atomicRequired': atomicRequired,
      'calls': [
        for (var i = 0; i < calls; i++) {'to': kOtherAddress, 'value': '0x1'},
      ],
      'capabilities': ?capabilities,
    };

    test('capabilities report non-atomic EOA batching per chain', () async {
      final caps = await handler.handleRequest('wallet_getCapabilities', [
        kWalletAddress,
      ]);
      expect(caps, {
        '0x1': {
          'atomic': {'status': 'unsupported'},
        },
        '0xa': {
          'atomic': {'status': 'unsupported'},
        },
      });
      final only = await handler.handleRequest('wallet_getCapabilities', [
        kWalletAddress,
        ['0xa'],
      ]);
      expect((only as Map).keys, ['0xa']);
      expect(
        () => handler.handleRequest('wallet_getCapabilities', [kOtherAddress]),
        throwsRpcError(4100),
      );
    });

    test('bundle preconditions map to the EIP-5792 error codes', () {
      expect(
        () => handler.handleRequest('wallet_sendCalls', [
          bundle(atomicRequired: true),
        ]),
        throwsRpcError(5760),
      );
      expect(
        () =>
            handler.handleRequest('wallet_sendCalls', [bundle(chainId: '0xa')]),
        throwsRpcError(5710),
      );
      expect(
        () => handler.handleRequest('wallet_sendCalls', [bundle(calls: 11)]),
        throwsRpcError(5740),
      );
      expect(
        () => handler.handleRequest('wallet_sendCalls', [
          bundle(
            capabilities: {
              'paymasterService': {'url': 'https://pm.example'},
            },
          ),
        ]),
        throwsRpcError(5700),
      );
      expect(
        () => handler.handleRequest('wallet_getCallsStatus', ['0xunknown']),
        throwsRpcError(5730),
      );
    });

    test(
      'rejecting the second call stops before signing either call',
      () async {
        var approvals = 0;
        handler.onSigningRequest = ({
          required origin,
          required method,
          required details,
        }) async => ++approvals == 1;
        await expectLater(
          handler.handleRequest('wallet_sendCalls', [bundle(calls: 2)]),
          throwsRpcError(4001),
        );
        expect(approvals, 2);
      },
    );

    test(
      'call-level required capabilities are checked before approvals',
      () async {
        final request = bundle(calls: 2);
        request['calls'] = [
          {'to': kOtherAddress},
          {
            'to': kOtherAddress,
            'capabilities': {'paymaster': {}},
          },
        ];
        await expectLater(
          handler.handleRequest('wallet_sendCalls', [request]),
          throwsRpcError(5700),
        );
      },
    );

    test('a rejected batch cannot report confirmed', () async {
      final request = bundle()..['id'] = '0x1234';
      await expectLater(
        handler.handleRequest('wallet_sendCalls', [request]),
        throwsRpcError(4001),
      );
      await expectLater(
        handler.handleRequest('wallet_getCallsStatus', ['0x1234']),
        throwsRpcError(5730),
      );
    });

    test('each call needs its own approval; rejection stops the bundle', () {
      // No approval UI wired → the first call is rejected like a user "no".
      expect(
        () => handler.handleRequest('wallet_sendCalls', [bundle(calls: 2)]),
        throwsRpcError(4001),
      );
    });
  });

  group('方法准入：eth_sign 拒绝与未知方法拒绝', () {
    late DAppRequestHandler handler;

    setUp(() {
      handler = DAppRequestHandler(ethCoinModels: [makeEthModel()]);
    });

    test('eth_sign 必须被拒绝（签任意数据的危险方法）', () {
      expect(
        () => handler.handleRequest('eth_sign', [kWalletAddress, '0xdead']),
        throwsA(
          predicate(
            (e) =>
                e is Exception &&
                e.toString().contains('eth_sign is disabled for security'),
          ),
        ),
      );
    });

    test('即使设置了审批回调，eth_sign 依然被拒且不触发审批', () async {
      var approvalCalled = false;
      handler.onSigningRequest =
          ({
            required String origin,
            required String method,
            required Map<String, dynamic> details,
          }) async {
            approvalCalled = true;
            return true;
          };
      await expectLater(
        () => handler.handleRequest('eth_sign', [kWalletAddress, '0xdead']),
        throwsA(isA<Exception>()),
      );
      expect(approvalCalled, isFalse);
    });

    test('未知方法抛 -32601（不盲目转发到 RPC）', () {
      // wallet_watchAsset is supported now; malformed params are -32602.
      expect(
        () => handler.handleRequest('wallet_watchAsset', []),
        throwsRpcError(-32602),
      );
      expect(
        () => handler.handleRequest('wallet_watchAsset', [
          {'type': 'ERC721', 'options': {}},
        ]),
        throwsRpcError(-32602),
      );
      expect(
        () => handler.handleRequest('wallet_watchAsset', [
          {
            'type': 'ERC20',
            'options': {'address': 'not-an-address'},
          },
        ]),
        throwsRpcError(-32602),
      );
      expect(
        () => handler.handleRequest('evil_customMethod', []),
        throwsRpcError(-32601),
      );
    });
  });

  group('地址冒名防护：DApp 声明地址 != 钱包地址 → -32602 且不进审批', () {
    late DAppRequestHandler handler;
    late int approvalCallCount;

    setUp(() {
      handler = DAppRequestHandler(ethCoinModels: [makeEthModel()]);
      approvalCallCount = 0;
      handler.onSigningRequest =
          ({
            required String origin,
            required String method,
            required Map<String, dynamic> details,
          }) async {
            approvalCallCount++;
            return true; // 即使「用户同意」，也不应走到这一步
          };
    });

    test('personal_sign 地址不匹配', () async {
      await expectLater(
        () => handler.handleRequest('personal_sign', [
          '0xdeadbeef',
          kOtherAddress,
        ]),
        throwsRpcError(-32602),
      );
      expect(approvalCallCount, 0);
    });

    test('eth_signTypedData_v4 地址不匹配', () async {
      await expectLater(
        () => handler.handleRequest('eth_signTypedData_v4', [
          kOtherAddress,
          '{"types":{}}',
        ]),
        throwsRpcError(-32602),
      );
      expect(approvalCallCount, 0);
    });

    test('eth_sendTransaction from 不匹配', () async {
      await expectLater(
        () => handler.handleRequest('eth_sendTransaction', [
          <String, dynamic>{'from': kOtherAddress, 'to': kWalletAddress},
        ]),
        throwsRpcError(-32602),
      );
      expect(approvalCallCount, 0);
    });

    test('eth_signTransaction from 不匹配', () async {
      await expectLater(
        () => handler.handleRequest('eth_signTransaction', [
          <String, dynamic>{'from': kOtherAddress},
        ]),
        throwsRpcError(-32602),
      );
      expect(approvalCallCount, 0);
    });

    test('地址比较不区分大小写：全大写钱包地址可通过校验（止步于审批）', () async {
      // 用全大写形式声明同一地址：应通过地址校验、进入审批环节。
      // 审批回调此处未设置返回 false 场景——改用未审批 handler 验证：
      final noApproval = DAppRequestHandler(ethCoinModels: [makeEthModel()]);
      final upper = '0x${kWalletAddress.substring(2).toUpperCase()}';
      // 抛的是 4001（用户拒绝/无审批通道）而非 -32602（地址不匹配），
      // 证明大小写不同的同一地址通过了地址校验
      await expectLater(
        () => noApproval.handleRequest('personal_sign', ['0xdead', upper]),
        throwsRpcError(4001),
      );
    });
  });

  group('审批闸门：onSigningRequest 未设置 → 一律 4001 User rejected', () {
    late DAppRequestHandler handler;

    setUp(() {
      // 不设置 onSigningRequest —— _requestApproval 应默认返回 false
      handler = DAppRequestHandler(ethCoinModels: [makeEthModel()]);
    });

    // 敏感方法清单（对应 BrowserProvider._sensitiveMethods，私有无法直测，
    // 此处按行为逐一覆盖：全部需要用户审批，无审批通道时以 4001 终止，
    // 不触网、不取私钥）。eth_sign 在上方单独覆盖（直接拒绝）。
    final sensitiveCases = <String, List<dynamic>>{
      'personal_sign': ['0xdeadbeef', kWalletAddress],
      'eth_signTypedData': [kWalletAddress, '{"types":{}}'],
      'eth_signTypedData_v3': [kWalletAddress, '{"types":{}}'],
      'eth_signTypedData_v4': [kWalletAddress, '{"types":{}}'],
      'eth_sendTransaction': [
        <String, dynamic>{'from': kWalletAddress, 'to': kOtherAddress},
      ],
      'eth_signTransaction': [
        <String, dynamic>{'from': kWalletAddress},
      ],
    };

    for (final entry in sensitiveCases.entries) {
      test('${entry.key} 无审批通道 → 4001（不进入取私钥/触网环节）', () {
        // 若越过审批闸门，会先命中 globalProviderContainer 未初始化 /
        // 'Wallet service not available' 等错误而非 4001——
        // 因此 4001 断言本身就证明流程止步于审批
        expect(
          () => handler.handleRequest(entry.key, entry.value),
          throwsRpcError(4001),
        );
      });
    }

    test('用户明确拒绝（回调返回 false）→ 4001，回调恰被调用一次', () async {
      var callCount = 0;
      handler.onSigningRequest =
          ({
            required String origin,
            required String method,
            required Map<String, dynamic> details,
          }) async {
            callCount++;
            return false; // 用户点了拒绝
          };
      await expectLater(
        () => handler.handleRequest('personal_sign', [
          '0xdeadbeef',
          kWalletAddress,
        ]),
        throwsRpcError(4001),
      );
      expect(callCount, 1);
    });

    test('审批回调收到真实 DApp origin 与方法名', () async {
      String? seenOrigin;
      String? seenMethod;
      handler.dappOrigin = 'https://app.uniswap.org';
      handler.onSigningRequest =
          ({
            required String origin,
            required String method,
            required Map<String, dynamic> details,
          }) async {
            seenOrigin = origin;
            seenMethod = method;
            return false;
          };
      await expectLater(
        () => handler.handleRequest('personal_sign', [
          '0xdeadbeef',
          kWalletAddress,
        ]),
        throwsRpcError(4001),
      );
      expect(seenOrigin, 'https://app.uniswap.org');
      expect(seenMethod, 'personal_sign');
    });
  });
}
