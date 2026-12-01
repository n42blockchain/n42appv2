import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/services/token_approval_service.dart';
import 'package:web3dart/web3dart.dart';

const _owner = '0x93E5769b7c1a452dd4686e802CA49aBB132f1d94';
const _usdc = ApprovalToken(
  address: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48',
  symbol: 'USDC',
  decimals: 6,
);

Uint8List _uint(BigInt v) =>
    Uint8List.fromList(hexToBytes(v.toRadixString(16).padLeft(64, '0')));

/// ABI-encoded `(bool success, bytes returnData)[]` as aggregate3 returns.
String _aggregateResult(List<(bool, Uint8List)> entries) {
  // A function's return values are a tuple: the array sits behind an offset.
  const type = TupleType([
    DynamicLengthArray(type: TupleType([BoolType(), DynamicBytes()])),
  ]);
  final buffer = LengthTrackingByteSink();
  type.encode([
    [
      for (final e in entries) [e.$1, e.$2],
    ],
  ], buffer);
  return bytesToHex(buffer.asBytes(), include0x: true);
}

void main() {
  final spenders = TokenApprovalService.knownSpenders.keys.toList();
  final max = (BigInt.one << 256) - BigInt.one;

  test('scan call targets every token × spender pair through aggregate3', () {
    final data = TokenApprovalService.encodeScan(_owner, [_usdc]);
    expect(
      data.substring(0, 10),
      '0x82ad56cb',
    ); // aggregate3((address,bool,bytes)[])
    expect(
      data.toLowerCase(),
      contains(
        'dd62ed3e${'93e5769b7c1a452dd4686e802ca49abb132f1d94'.padLeft(64, '0')}',
      ),
    );
  });

  test('decodes non-zero allowances and skips failed sub-calls', () {
    final entries = [
      for (var i = 0; i < spenders.length; i++)
        switch (i) {
          0 => (true, _uint(max)), // Permit2: unlimited
          6 => (true, _uint(BigInt.from(149578))), // 1inch v6: small
          7 => (false, Uint8List(0)), // reverted
          _ => (true, _uint(BigInt.zero)),
        },
    ];
    final approvals = TokenApprovalService.decodeScan(
      _aggregateResult(entries),
      [_usdc],
    );
    expect(approvals, hasLength(2));
    expect(approvals[0].spender, spenders[0]);
    expect(approvals[0].isUnlimited, isTrue);
    expect(approvals[1].spenderName, '1inch Router v6');
    expect(approvals[1].allowance, BigInt.from(149578));
    expect(approvals[1].isUnlimited, isFalse);
  });

  test('malformed RPC output is a FormatException', () {
    expect(
      () => TokenApprovalService.decodeScan('0x1234', [_usdc]),
      throwsFormatException,
    );
  });

  test('a result of the wrong size is rejected', () {
    expect(
      () => TokenApprovalService.decodeScan(
        _aggregateResult([(true, _uint(BigInt.one))]),
        [_usdc],
      ),
      throwsFormatException,
    );
  });

  test('revoke sets the allowance to zero for that spender', () {
    expect(
      TokenApprovalService.revokeCalldata(spenders[0]),
      '0x095ea7b3'
      '${'000000000022d473030f116ddee9f6b43ac78ba3'.padLeft(64, '0')}'
      '${'0' * 64}',
    );
  });
}
