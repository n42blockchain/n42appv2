import 'dart:ffi';
import 'dart:io';

import 'package:n42_wallet/features/wallet/falcon/falcon_crypto.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_exchange.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_transaction.dart';

void main() {
  final path = Platform.environment['N42_PQ_LIBRARY'];
  final crypto = FalconCrypto(DynamicLibrary.open(path!));
  final pair = crypto.generate();
  final tx = FalconTransaction(
    chainId: BigInt.from(1142),
    nonce: BigInt.zero,
    recipient: '0x2222222222222222222222222222222222222222',
    value: BigInt.from(123456789),
    gas: BigInt.from(21000),
    tipCap: BigInt.from(1000000000),
    feeCap: BigInt.from(10000000000),
    publicKey: pair.publicKey,
  );
  final data = FalconExchange.transfer(
    tx,
    crypto.sign(pair.secretKey, tx.digest),
  );
  pair.secretKey.fillRange(0, pair.secretKey.length, 0);
  FalconExchange.verifyTransfer(data, crypto);
  File('wallet.json').writeAsStringSync(data);
}
