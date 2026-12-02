// Cross-platform signing vectors for the non-EVM chains whose native signers
// take hand-built txData maps. Every signature here is deterministic (RFC 6979
// ECDSA or Ed25519), so iOS and Android must print byte-identical VECTOR
// lines for the same input; run on both and diff the output. Each case also
// checks the fields that used to be dropped or mis-parsed.
//
// Uses the public "abandon … about" test mnemonic only. Never run integration
// tests on a simulator that holds real wallets: installing the test build
// replaces the app and its keychain-backed wallet list.
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';

const _mnemonic =
    'abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about';

String _hex(List<int> b) =>
    b.map((e) => e.toRadixString(16).padLeft(2, '0')).join();

bool _contains(List<int> haystack, List<int> needle) {
  outer:
  for (var i = 0; i + needle.length <= haystack.length; i++) {
    for (var j = 0; j < needle.length; j++) {
      if (haystack[i + j] != needle[j]) continue outer;
    }
    return true;
  }
  return false;
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final t = Trustdart();

  Future<String> addr(String coin, String path) async {
    final m = await t.generateAddress(
      coin,
      path,
      'legacy',
      mnemonic: _mnemonic,
    );
    return m['legacy'] as String;
  }

  Future<String> sign(String name, String coin, String path, Map data) async {
    final out = await t.signTransaction(
      coin,
      path,
      data,
      mnemonic: _mnemonic,
    );
    debugPrint('VECTOR $name $out');
    expect(out, isNotEmpty, reason: '$name signing failed');
    return out;
  }

  testWidgets('XRP destination tag', (tester) async {
    const path = "m/44'/144'/0'/0/0";
    final to = await addr('XRP', path);
    Map<String, dynamic> data(int? tag) => {
      'amount': '1000000',
      'sequence': 7,
      'ledgerIndex': 90000000,
      'fee': '12',
      'toAddress': to,
      'txType': 'XRP',
      'issuer': '',
      'currency': '',
      if (tag != null) 'destinationTag': tag,
    };
    final tagged = await sign('xrp_tag', 'XRP', path, data(123456789));
    // DestinationTag = UInt32 field 14 → header 0x2E, then the tag.
    expect(tagged.toLowerCase(), contains('2e075bcd15'));
    // WalletCore 4.10 omits a zero tag. Refuse that payment before signing.
    expect(await t.signTransaction('XRP', path, data(0), mnemonic: _mnemonic), isEmpty);
    final plain = await sign('xrp_notag', 'XRP', path, data(null));
    expect(plain.toLowerCase(), isNot(contains('2e075bcd15')));
  });

  testWidgets('TON transfer with comment', (tester) async {
    const path = "m/44'/607'/0'";
    final me = await addr('TON', path);
    final data = {
      'amount': '3b9aca00', // 1 TON, hex as TonSender sends it
      'toAddress': me,
      'fromAddress': me,
      'sequenceNumber': 3,
      'contractAddress': '',
      'expireAt': 1900000000,
      'memo': 'deposit-42',
      'bounceable': false,
    };
    final out = await sign('ton_memo', 'TON', path, data);
    // withHash adds the external message hash TonSender records.
    final withHash = jsonDecode(
      await sign('ton_hash', 'TON', path, {...data, 'withHash': true}),
    ) as Map;
    expect(withHash['boc'], out);
    expect(withHash['hash'], matches(RegExp(r'^[0-9a-f]{64}$')));
    final boc = base64.decode(out); // single base64, not base64-of-base64
    expect(_hex(boc.sublist(0, 4)), 'b5ee9c72');
    expect(_contains(boc, utf8.encode('deposit-42')), isTrue);
  });

  testWidgets('TON jetton (USDT) transfer', (tester) async {
    const path = "m/44'/607'/0'";
    final me = await addr('TON', path);
    // A sample jetton wallet address stands in for the sender's own USDT
    // jetton wallet (the outgoing message goes there, not to the master).
    const jettonWallet = 'EQCxE6mUtQJKFnGfaROTKOt1lZbDiiX1kCixRv7Nw2Id_sDs';
    final out = await sign('ton_jetton', 'TON', path, {
      'amount': 'f4240', // 1 USDT (6 decimals)
      'toAddress': me,
      'fromAddress': me,
      'sequenceNumber': 3,
      'contractAddress': jettonWallet,
      'attachedAmount': '2faf080', // 0.05 TON
      'forwardAmount': '01', // 1 nanoton: recipient gets a notification
      'expireAt': 1900000000,
      'memo': 'usdt-deposit-7',
    });
    final boc = base64.decode(out);
    expect(_hex(boc.sublist(0, 4)), 'b5ee9c72');
    // op::transfer of TEP-74 starts a cell, so it is byte aligned.
    expect(_contains(boc, [0x0f, 0x8a, 0x7e, 0xa5]), isTrue);
    expect(_contains(boc, utf8.encode('usdt-deposit-7')), isTrue);
  });

  for (final (coin, path, chainId, denom, prefix) in const [
    ('ATOM', "m/44'/118'/0'/0/0", 'cosmoshub-4', 'uatom', 'cosmos1'),
    ('OSMO', "m/44'/118'/0'/0/0", 'osmosis-1', 'uosmo', 'osmo1'),
    ('INJ', "m/44'/60'/0'/0/0", 'injective-1', 'inj', 'inj1'),
  ]) {
    testWidgets('Cosmos $coin protobuf tx', (tester) async {
      final me = await addr(coin, path);
      expect(me, startsWith(prefix));
      final out = await sign('cosmos_$coin', coin, path, {
        'chainId': chainId,
        'toAddress': me,
        'accountNumber': '1234',
        'sequence': '5',
        'memo': 'memo-$coin',
        'fee': {'gas': '200000', 'amount': '5000', 'denom': denom},
        'amount': {'amount': '1000', 'denom': denom},
      });
      final tx = base64.decode(out); // tx_bytes, ready for /txs
      expect(_contains(tx, utf8.encode(me)), isTrue, reason: 'from/to');
      expect(_contains(tx, utf8.encode('memo-$coin')), isTrue);
      expect(_contains(tx, utf8.encode(denom)), isTrue);
      if (coin == 'INJ') {
        expect(
          _contains(tx, utf8.encode('/injective.crypto.v1beta1.ethsecp256k1')),
          isTrue,
        );
      } else {
        expect(
          _contains(tx, utf8.encode('/cosmos.crypto.secp256k1.PubKey')),
          isTrue,
        );
      }
    });
  }

  testWidgets('VeChain transfer', (tester) async {
    const path = "m/44'/818'/0'/0/0";
    final me = await addr('VET', path);
    // blockRef = first 8 bytes of a block ID, as VetSender now passes it.
    final blockRef = BigInt.parse('0x0134a6e5f1b2c3d4'.substring(2), radix: 16);
    final out = await sign('vet', 'VET', path, {
      'toAddress': me,
      'amount': '0xde0b6b3a7640000',
      'gas': '21000',
      'chainTag': '${0x4a}',
      'blockRef': blockRef.toString(),
      'expiration': '32',
      'gasPriceCoef': '0',
      'nonce': '305419896',
      'clauses': [],
    });
    final hex = out.toLowerCase();
    expect(hex, startsWith('0x'));
    // RLP: chainTag 0x4a, then blockRef as an 8-byte string (0x88 prefix).
    expect(hex, contains('4a880134a6e5f1b2c3d4'));
  });

  testWidgets('Polkadot mortal transfer', (tester) async {
    const path = "m/44'/354'/0'/0'/0'";
    final me = await addr('DOT', path);
    final out = await sign('dot', 'DOT', path, {
      'amount': '0x2540be400', // 1 DOT
      'toAddress': me,
      'genesisHash':
          '0x91b171bb158e2d3848fa23a9f1c25182fb8e20313b2c1eb49219da7a70ce90c3',
      'blockHash':
          '0x343a3f4258fd92f5ca6ca5abdf473d86a78b0bcd0dc09c568ca594245cc8c642',
      'nonce': 0,
      'specVersion': 1003000,
      'transactionVersion': 26,
      'blockNumber': 3541050,
    });
    expect(out, startsWith('0x')); // author_submitExtrinsic needs it
  });

  testWidgets('Filecoin transfer', (tester) async {
    const path = "m/44'/461'/0'/0/0";
    final me = await addr('FIL', path);
    final out = await sign('fil', 'FIL', path, {
      'amount': 'de0b6b3a7640000', // 1 FIL
      'toAddress': me,
      'nonce': '2',
      'gasLimit': '1000000',
      'gasFeeCap': '186a0', // 100000
      'gasPremium': '4e20', // 20000
    });
    final msg = (jsonDecode(out) as Map)['Message'] as Map;
    expect(msg['Value'], '1000000000000000000');
    expect(msg['GasFeeCap'], '100000');
    expect(msg['GasPremium'], '20000');
  });

  testWidgets('Zilliqa transfer', (tester) async {
    const path = "m/44'/313'/0'/0/0";
    final me = await addr('ZIL', path);
    final out = await sign('zil', 'ZIL', path, {
      'version': 65537,
      'nonce': 4,
      'toAddress': me,
      'amount': 'e8d4a51000', // 1 ZIL = 1e12 Qa
      'gasPrice': '77359400', // 2e9 Qa
      'gasLimit': '50',
    });
    final m = jsonDecode(out) as Map;
    expect(m['amount'], '1000000000000');
    expect(m['gasPrice'], '2000000000');
  });
}
