// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';
import 'dart:typed_data';

import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';
import 'package:wallet/wallet.dart' show EthereumAddress;
import 'package:web3dart/web3dart.dart';

/// An ERC-20 token held in the wallet.
class ApprovalToken {
  const ApprovalToken({
    required this.address,
    required this.symbol,
    required this.decimals,
  });

  final String address;
  final String symbol;
  final int decimals;
}

/// A non-zero allowance the owner granted to a known spender.
class TokenApproval {
  const TokenApproval({
    required this.token,
    required this.spender,
    required this.spenderName,
    required this.allowance,
  });

  final ApprovalToken token;
  final String spender;
  final String spenderName;
  final BigInt allowance;

  /// Allowances at or above 2^255 are "unlimited" (max uint256 approvals,
  /// including ones a spender has drawn down slightly).
  bool get isUnlimited => allowance >= (BigInt.one << 255);
}

/// Finds and revokes ERC-20 approvals to well-known spender contracts.
///
/// Coverage is deliberately bounded: without an indexer of `Approval` events
/// only the spenders listed here can be checked. They cover the DEX routers,
/// aggregators and NFT marketplaces where most standing approvals live.
class TokenApprovalService {
  TokenApprovalService._();

  /// Same address on every chain it is deployed to (CREATE2 / keyless).
  static const multicall3 = '0xcA11bde05977b3631167028862bE2a173976CA11';

  /// Spender contracts checked on every EVM chain. An address with no
  /// contract on a chain simply has zero allowance there.
  static const knownSpenders = <String, String>{
    '0x000000000022D473030F116dDEE9F6B43aC78BA3': 'Uniswap Permit2',
    '0x68b3465833fb72A70ecDF485E0e4C7bD8665Fc45': 'Uniswap SwapRouter02',
    '0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D': 'Uniswap V2 Router',
    '0xE592427A0AEce92De3Edee1F18E0157C05861564': 'Uniswap V3 Router',
    '0x3fC91A3afd70395Cd496C647d5a6CC9D4B2b7FAD': 'Uniswap Universal Router',
    '0x66a9893cC07D91D95644AEDD05D03f95e1dBA8Af': 'Uniswap Universal Router',
    '0x111111125421cA6dc452d289314280a0f8842A65': '1inch Router v6',
    '0x1111111254EEB25477B68fb85Ed929f73A960582': '1inch Router v5',
    '0xDef1C0ded9bec7F1a1670819833240f027b25EfF': '0x Exchange Proxy',
    '0x1E0049783F008A0085193E00003D00cd54003c71': 'OpenSea Seaport',
    '0xDEF171Fe48CF0115B1d80b88dc8eAB59176FEe57': 'ParaSwap v5',
    '0x6A000F20005980200259B80c5102003040001068': 'ParaSwap v6',
    '0xC92E8bdf79f0507f65a392b0ab4667716BFE0110': 'CoW Protocol',
    '0xd9e1cE17f2641f24aE83637ab66a2cca9C378B9F': 'SushiSwap Router',
  };

  static final ContractFunction _aggregate3 = ContractAbi.fromJson(
    jsonEncode([
      {
        'name': 'aggregate3',
        'type': 'function',
        'stateMutability': 'payable',
        'inputs': [
          {
            'name': 'calls',
            'type': 'tuple[]',
            'components': [
              {'name': 'target', 'type': 'address'},
              {'name': 'allowFailure', 'type': 'bool'},
              {'name': 'callData', 'type': 'bytes'},
            ],
          },
        ],
        'outputs': [
          {
            'name': 'returnData',
            'type': 'tuple[]',
            'components': [
              {'name': 'success', 'type': 'bool'},
              {'name': 'returnData', 'type': 'bytes'},
            ],
          },
        ],
      },
    ]),
    'Multicall3',
  ).functions.single;

  static Uint8List _word(BigInt v) =>
      Uint8List.fromList(hexToBytes(v.toRadixString(16).padLeft(64, '0')));

  static Uint8List _addressWord(String address) =>
      _word(BigInt.parse(strip0x(address), radix: 16));

  /// `allowance(owner, spender)` call data.
  static Uint8List allowanceCall(String owner, String spender) =>
      Uint8List.fromList([
        ...hexToBytes('dd62ed3e'),
        ..._addressWord(owner),
        ..._addressWord(spender),
      ]);

  /// `approve(spender, 0)` call data: revokes the approval.
  static String revokeCalldata(String spender) => bytesToHex(
    Uint8List.fromList([
      ...hexToBytes('095ea7b3'),
      ..._addressWord(spender),
      ..._word(BigInt.zero),
    ]),
    include0x: true,
  );

  /// Encodes one Multicall3 `aggregate3` call covering every token × spender
  /// pair, in token-major order (exposed for tests).
  static String encodeScan(String owner, List<ApprovalToken> tokens) {
    final calls = [
      for (final t in tokens)
        for (final spender in knownSpenders.keys)
          [
            EthereumAddress.fromHex(t.address),
            true,
            allowanceCall(owner, spender),
          ],
    ];
    return bytesToHex(_aggregate3.encodeCall([calls]), include0x: true);
  }

  /// Decodes an `aggregate3` result into the non-zero approvals.
  static List<TokenApproval> decodeScan(
    String result,
    List<ApprovalToken> tokens,
  ) {
    final List decoded;
    try {
      decoded = _aggregate3.decodeReturnValues(result).single as List;
    } catch (_) {
      throw const FormatException('Malformed multicall result');
    }
    final spenders = knownSpenders.entries.toList();
    if (decoded.length != tokens.length * spenders.length) {
      throw const FormatException('Unexpected multicall result size');
    }
    final approvals = <TokenApproval>[];
    for (var i = 0; i < decoded.length; i++) {
      final entry = decoded[i] as List;
      final ok = entry[0] as bool;
      final data = entry[1] as Uint8List;
      if (!ok || data.length < 32) continue;
      final allowance = bytesToUnsignedInt(data.sublist(0, 32));
      if (allowance == BigInt.zero) continue;
      final spender = spenders[i % spenders.length];
      approvals.add(
        TokenApproval(
          token: tokens[i ~/ spenders.length],
          spender: spender.key,
          spenderName: spender.value,
          allowance: allowance,
        ),
      );
    }
    return approvals;
  }

  /// Non-zero allowances [owner] granted to known spenders on the chain
  /// served by [rpc]. Tokens are scanned in chunks to stay within RPC
  /// call-size limits. Throws when the RPC or Multicall3 is unavailable.
  static Future<List<TokenApproval>> scan({
    required String rpc,
    required String owner,
    required List<ApprovalToken> tokens,
    int tokensPerCall = 20,
  }) async {
    final api = EthAPI.init(null, rpc, null);
    final out = <TokenApproval>[];
    for (var i = 0; i < tokens.length; i += tokensPerCall) {
      final chunk = tokens.sublist(
        i,
        i + tokensPerCall > tokens.length ? tokens.length : i + tokensPerCall,
      );
      final res = await api.baseRPCEth('eth_call', [
        {'to': multicall3, 'data': encodeScan(owner, chunk)},
        'latest',
      ], enableRetry: false);
      final raw = res.valueOrNull;
      if (raw is! String || raw.length <= 2) {
        throw StateError('Allowance lookup failed');
      }
      out.addAll(decodeScan(raw, chunk));
    }
    return out;
  }
}
