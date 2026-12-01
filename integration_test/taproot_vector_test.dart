// Native BIP-86 first receiving address and offline spending fixture.
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';

const _mnemonic =
    'abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about';
const _path = "m/86'/0'/0'/0/0";

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('taproot vectors', (tester) async {
    final t = Trustdart();
    final addrs = await t.generateAddress(
      'BTC',
      _path,
      'taproot',
      mnemonic: _mnemonic,
    );
    expect(
      addrs['taproot'],
      'bc1p5cyxnuxmeuwuvkwfem96lqzszd02n6xdcjrs20cac6yqjjwudpxqkedrcr',
    );
    for (final (coin, path, expected) in const [
      ('DOGE', "m/44'/3'/0'/0/0", 'DBus3bamQjgJULBJtYXpEzDWQRwF5iwxgC'),
      ('BCH', "m/44'/145'/0'/0/0", '1mW6fDEMjKrDHvLvoEsaeLxSCzZBf3Bfg'),
      ('DASH', "m/44'/5'/0'/0/0", 'XoJA8qE3N2Y3jMLEtZ3vcN42qseZ8LvFf5'),
      ('LTC', "m/44'/2'/0'/0/0", 'LUWPbpM43E2p7ZSh8cyTBEkvpHmr3cB8Ez'),
    ]) {
      final addresses = await t.generateAddress(
        coin,
        path,
        'legacy',
        mnemonic: _mnemonic,
      );
      expect(addresses['legacy'], expected, reason: coin);
    }

    final txData = {
      'utxo': [
        {
          'txid': 'aa' * 32,
          'vout': 0,
          'value': '100000',
          'script': '5120a60869f0dbcf1dc659c9cecbaf8050135ea9e8cdc487053f1dc6880949dc684c',
        },
      ],
      'toAddress': 'bc1qxy2kgdygjrsqtzq2n0yrf2493p83kkfjhx0wlh',
      'amount': 50000,
      'byteFee': 2,
      'changeAddress': addrs['taproot'],
      'max': false,
    };
    final size = await t.signTransactionMaxValue(
      'BTC',
      _path,
      txData,
      mnemonic: _mnemonic,
    );
    expect(int.tryParse(size), inInclusiveRange(100, 200));
    final signed = await t.signTransaction(
      'BTC',
      _path,
      txData,
      mnemonic: _mnemonic,
    );
    expect(signed.replaceFirst(RegExp(r'^0x'), ''), startsWith('020000000001'));
  });

  testWidgets('SegWit fee planning reports virtual bytes', (tester) async {
    const path = "m/84'/0'/0'/0/0";
    final size = await Trustdart().signTransactionMaxValue('BTC', path, {
      'utxo': [
        {
          'txid': 'aa' * 32,
          'vout': 0,
          'value': '100000',
          'script': '0014c0cebcd6c3d3ca8c75dc5ec62ebe55330ef910e2',
        },
      ],
      'toAddress': 'bc1qxy2kgdygjrsqtzq2n0yrf2493p83kkfjhx0wlh',
      'amount': 50000,
      'byteFee': 2,
      'changeAddress': 'bc1qcr8te4kr609gcawutmrza0j4xv80jy8z306fyu',
      'max': false,
    }, mnemonic: _mnemonic);
    expect(int.tryParse(size), inInclusiveRange(140, 141));
  });
}
