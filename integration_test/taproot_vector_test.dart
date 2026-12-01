// Prints native Taproot derivation and signing results for the BIP-86 test
// mnemonic so they can be checked against the BIP-86 / BIP-341 references.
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
    // ignore: avoid_print
    print('TAPROOT_ADDR=${addrs['taproot']}');
    for (final (coin, path) in const [
      ('DOGE', "m/44'/3'/0'/0/0"),
      ('BCH', "m/44'/145'/0'/0/0"),
      ('DASH', "m/44'/5'/0'/0/0"),
      ('LTC', "m/44'/2'/0'/0/0"),
    ]) {
      final m = await t.generateAddress(
        coin,
        path,
        'legacy',
        mnemonic: _mnemonic,
      );
      // ignore: avoid_print
      print('LEGACY_$coin=${m['legacy']}');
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
    // ignore: avoid_print
    print('TAPROOT_VSIZE=$size');
    final signed = await t.signTransaction(
      'BTC',
      _path,
      txData,
      mnemonic: _mnemonic,
    );
    // ignore: avoid_print
    print('TAPROOT_SIGNED=$signed');
    expect(signed, isNotEmpty);
  });
}
