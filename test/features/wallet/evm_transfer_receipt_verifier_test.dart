import 'package:flutter_test/flutter_test.dart';
import 'package:n42_chat/n42_chat.dart';
import 'package:n42_wallet/features/wallet/services/evm_transfer_receipt_verifier.dart';

void main() {
  final hash = '0x${'a' * 64}';
  const sender = '0x1111111111111111111111111111111111111111';
  const receiver = '0x2222222222222222222222222222222222222222';
  const token = '0x3333333333333333333333333333333333333333';
  final blockHash = '0x${'b' * 64}';
  const transferTopic =
      '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef';

  WalletTransferReceiptRequest request({
    String assetType = 'native',
    String? assetId,
    String amount = '1.25',
  }) => WalletTransferReceiptRequest(
    transactionHash: hash,
    senderAddress: sender,
    receiverAddress: receiver,
    amount: amount,
    chain: 'ETH',
    network: 'mainnet',
    assetType: assetType,
    assetId: assetId,
  );

  Map<String, Object?> nativeTx({
    String? from,
    String? to,
    String? value,
    String input = '0x',
  }) => {
    'hash': hash,
    'blockHash': blockHash,
    'blockNumber': '0x10',
    'from': from ?? sender,
    'to': to ?? receiver,
    'value': value ?? '0x1158e460913d0000', // 1.25 ETH
    'input': input,
  };

  Map<String, Object?> nativeReceipt({
    String status = '0x1',
    String blockNumber = '0x10',
  }) => {
    'transactionHash': hash,
    'blockHash': blockHash,
    'status': status,
    'blockNumber': blockNumber,
    'logs': const <Object?>[],
  };

  Map<String, Object?> canonicalBlock(List<Object?> params, String hash) {
    expect(params, ['0x10', false]);
    return {'hash': hash};
  }

  Future<WalletTransferReceiptResult> verify(
    WalletTransferReceiptRequest request, {
    required Map<String, Object?> transaction,
    required Map<String, Object?>? receipt,
    String chainId = '0x1',
    String latestBlock = '0x1b',
    String? canonicalBlockHash,
    String canonicalNumber = '0x10',
    int decimals = 18,
  }) => EvmTransferReceiptVerifier.verify(
    request: request,
    expectedChainId: 1,
    requiredConfirmations: 12,
    decimals: decimals,
    rpcCall: (method, params) async => switch (method) {
      'eth_chainId' => chainId,
      'eth_getTransactionByHash' => transaction,
      'eth_getTransactionReceipt' => receipt,
      'eth_getBlockByNumber' => {
        ...canonicalBlock(params, canonicalBlockHash ?? blockHash),
        'number': canonicalNumber,
      },
      'eth_blockNumber' => latestBlock,
      _ => throw StateError('Unexpected RPC method $method'),
    },
  );

  for (final field in ['chainId', 'from', 'to', 'number']) {
    test('withholds confirmation on conflicting $field evidence', () async {
      final result = await verify(
        request(),
        transaction: {
          ...nativeTx(),
          'chainId': field == 'chainId' ? '0x2' : '0x1',
        },
        receipt: {
          ...nativeReceipt(),
          'from': field == 'from' ? receiver : sender,
          'to': field == 'to' ? sender : receiver,
        },
        canonicalNumber: field == 'number' ? '0x11' : '0x10',
      );
      expect(result.state, WalletTransferReceiptState.unavailable);
    });
  }

  test(
    'confirms only a receipt with enough blocks and exact native fields',
    () async {
      final result = await verify(
        request(),
        transaction: nativeTx(),
        receipt: nativeReceipt(),
      );

      expect(result.state, WalletTransferReceiptState.confirmed);
      expect(result.confirmations, 12);
      expect(result.requiredConfirmations, 12);
    },
  );

  test(
    'keeps an exact native transfer pending below finality threshold',
    () async {
      final result = await verify(
        request(),
        transaction: nativeTx(),
        receipt: nativeReceipt(),
        latestBlock: '0x15',
      );

      expect(result.state, WalletTransferReceiptState.pending);
      expect(result.confirmations, 6);
    },
  );

  test('rejects a different RPC chain and mismatched payment fields', () async {
    final wrongChain = await verify(
      request(),
      transaction: nativeTx(),
      receipt: nativeReceipt(),
      chainId: '0x5',
    );
    final wrongReceiver = await verify(
      request(),
      transaction: nativeTx(to: sender),
      receipt: nativeReceipt(),
    );
    final wrongAmount = await verify(
      request(),
      transaction: nativeTx(value: '0xde0b6b3a7640000'),
      receipt: nativeReceipt(),
    );

    expect(wrongChain.state, WalletTransferReceiptState.mismatch);
    expect(wrongReceiver.state, WalletTransferReceiptState.mismatch);
    expect(wrongAmount.state, WalletTransferReceiptState.mismatch);
  });

  test(
    'does not accept a native transaction when input data is missing',
    () async {
      final transaction = nativeTx()..remove('input');
      final result = await verify(
        request(),
        transaction: transaction,
        receipt: nativeReceipt(),
      );

      expect(result.state, WalletTransferReceiptState.mismatch);
    },
  );

  test('reports an on-chain reverted transaction as failed', () async {
    final result = await verify(
      request(),
      transaction: nativeTx(),
      receipt: nativeReceipt(status: '0x0'),
    );

    expect(result.state, WalletTransferReceiptState.failed);
  });

  test('keeps a transaction without a receipt pending', () async {
    final result = await verify(
      request(),
      transaction: nativeTx(),
      receipt: null,
    );

    expect(result.state, WalletTransferReceiptState.pending);
  });

  test('does not confirm a receipt from a block removed by a reorg', () async {
    final result = await verify(
      request(),
      transaction: nativeTx(),
      receipt: nativeReceipt(),
      canonicalBlockHash: '0x${'c' * 64}',
    );

    expect(result.state, WalletTransferReceiptState.pending);
  });

  test(
    'rejects inconsistent transaction and receipt inclusion fields',
    () async {
      final result = await verify(
        request(),
        transaction: nativeTx(),
        receipt: nativeReceipt(blockNumber: '0x11'),
      );

      expect(result.state, WalletTransferReceiptState.unavailable);
    },
  );

  Future<WalletTransferReceiptResult> tokenResult({
    Map<String, Object?> overrides = const {},
    bool duplicate = false,
    String? fromTopic,
  }) async {
    final amount = BigInt.from(124).toRadixString(16).padLeft(64, '0');
    final addressWord = receiver.substring(2).padLeft(64, '0');
    return verify(
      request(assetType: 'token', assetId: token, amount: '1.24'),
      transaction: {
        'hash': hash,
        'blockHash': blockHash,
        'blockNumber': '0x10',
        'from': sender,
        'to': token,
        'value': '0x0',
        'input': '0xa9059cbb$addressWord$amount',
      },
      receipt: {
        ...nativeReceipt(),
        'logs': [
          for (var i = 0; i < (duplicate ? 2 : 1); i++)
            {
              'address': token,
              'topics': [
                transferTopic,
                fromTopic ?? '0x${sender.substring(2).padLeft(64, '0')}',
                '0x$addressWord',
              ],
              'data': '0x$amount',
              ...overrides,
            },
        ],
      },
      decimals: 2,
    );
  }

  test('confirms a matching ERC-20 transfer', () async {
    expect((await tokenResult()).state, WalletTransferReceiptState.confirmed);
  });

  test(
    'rejects removed, unrelated or noncanonical Transfer evidence',
    () async {
      for (final fields in [
        {'removed': true},
        {'transactionHash': blockHash},
        {'blockHash': hash},
        {'blockNumber': '0x11'},
      ]) {
        expect(
          (await tokenResult(overrides: fields)).state,
          isNot(WalletTransferReceiptState.confirmed),
          reason: fields.keys.single,
        );
      }
      final padded = '0x${'f' * 24}${sender.substring(2)}';
      expect(
        (await tokenResult(fromTopic: padded)).state,
        isNot(WalletTransferReceiptState.confirmed),
      );
    },
  );

  test(
    'a repeated log index cannot turn two half payments into one payment',
    () async {
      final result = await tokenResult(
        duplicate: true,
        overrides: {
          'logIndex': '0x2',
          'data': '0x${BigInt.from(62).toRadixString(16).padLeft(64, '0')}',
        },
      );
      expect(result.state, isNot(WalletTransferReceiptState.confirmed));
    },
  );

  test(
    'rejects ERC-20 receipt when transfer log does not match exact amount',
    () async {
      final amount = BigInt.from(125).toRadixString(16).padLeft(64, '0');
      final addressWord = receiver.substring(2).padLeft(64, '0');
      final result = await verify(
        request(assetType: 'token', assetId: token, amount: '1.25'),
        transaction: {
          'hash': hash,
          'blockHash': blockHash,
          'blockNumber': '0x10',
          'from': sender,
          'to': token,
          'value': '0x0',
          'input': '0xa9059cbb$addressWord$amount',
        },
        receipt: {
          ...nativeReceipt(),
          'logs': [
            {
              'address': token,
              'topics': [
                transferTopic,
                '0x${sender.substring(2).padLeft(64, '0')}',
                '0x${receiver.substring(2).padLeft(64, '0')}',
              ],
              'data':
                  '0x${BigInt.from(124).toRadixString(16).padLeft(64, '0')}',
            },
          ],
        },
        decimals: 2,
      );

      expect(result.state, WalletTransferReceiptState.mismatch);
    },
  );

  test('rejects non-canonical ERC-20 calldata and short event data', () async {
    final amount = BigInt.from(125).toRadixString(16).padLeft(64, '0');
    final paddedAddress = '1${'0' * 23}${receiver.substring(2)}';
    final malformedCalldata = await verify(
      request(assetType: 'token', assetId: token, amount: '1.25'),
      transaction: {
        'hash': hash,
        'blockHash': blockHash,
        'blockNumber': '0x10',
        'from': sender,
        'to': token,
        'value': '0x0',
        'input': '0xa9059cbb$paddedAddress$amount',
      },
      receipt: nativeReceipt(),
      decimals: 2,
    );
    final shortEventData = await verify(
      request(assetType: 'token', assetId: token, amount: '1.25'),
      transaction: {
        'hash': hash,
        'blockHash': blockHash,
        'blockNumber': '0x10',
        'from': sender,
        'to': token,
        'value': '0x0',
        'input': '0xa9059cbb${receiver.substring(2).padLeft(64, '0')}$amount',
      },
      receipt: {
        ...nativeReceipt(),
        'logs': [
          {
            'address': token,
            'topics': [
              transferTopic,
              '0x${sender.substring(2).padLeft(64, '0')}',
              '0x${receiver.substring(2).padLeft(64, '0')}',
            ],
            'data': '0x7d',
          },
        ],
      },
      decimals: 2,
    );

    expect(malformedCalldata.state, WalletTransferReceiptState.mismatch);
    expect(shortEventData.state, WalletTransferReceiptState.mismatch);
  });
}
