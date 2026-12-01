import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_model_wallet_access.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';

void main() {
  group('editable EVM token metadata', () {
    CoinModel token({required bool verified}) {
      return CoinModel.fromMap({
        'blockchainType': 'Ethereum',
        'coinType': 'BNB',
        'isContract': true,
        'canEdit': true,
        'decimals': 6,
        'decimals_verified': verified,
        'balance': '502690',
        'coinPrice': 0.5,
        'percentage': 0.0,
      });
    }

    test('does not display an unverified cached raw balance', () {
      final coin = token(verified: false);

      applyCachedBalance(coin);

      expect(requiresEvmTokenMetadataVerification(coin), isTrue);
      expect(coin.balance, BigInt.zero);
      expect(coin.value, 0.0);
      expect(coin.loadError, isTrue);
    });

    test('uses cached balance after decimals are verified on-chain', () {
      final coin = token(verified: true);

      applyCachedBalance(coin);

      expect(requiresEvmTokenMetadataVerification(coin), isFalse);
      expect(coin.balanceStringAll(), '0.50269');
      expect(coin.value, closeTo(0.251345, 0.0000001));
      expect(coin.loadError, isFalse);
    });
  });

  group('contract token balance precision', () {
    test('does not expose cached raw units when decimals are missing', () {
      final token = CoinModel.fromMap({
        'blockchainType': 'Solana',
        'coinType': 'SOL',
        'isContract': true,
        'canEdit': true,
        'balance': '1000000000000000000000000000000',
        'coinPrice': 1.0,
      });

      applyCachedBalance(token);

      expect(token.balance, BigInt.zero);
      expect(token.value, 0.0);
      expect(token.loadError, isTrue);
    });

    test('keeps a valid zero-decimal token balance', () {
      final token = CoinModel.fromMap({
        'blockchainType': 'Solana',
        'coinType': 'SOL',
        'isContract': true,
        'canEdit': true,
        'decimals': 0,
        'balance': '123456789',
        'coinPrice': 1.0,
      });

      applyCachedBalance(token);

      expect(token.balanceStringAll(), '123456789');
      expect(token.value, 123456789.0);
      expect(token.loadError, isFalse);
    });
  });

  group('balance load warning', () {
    test('hides transient refresh errors for a zero balance', () {
      final coin = CoinModel()..loadError = true;

      expect(shouldShowBalanceLoadWarning(coin), isFalse);
    });

    test('warns when a non-zero cached balance may be stale', () {
      final coin = CoinModel()
        ..loadError = true
        ..balance = BigInt.one;

      expect(shouldShowBalanceLoadWarning(coin), isTrue);
    });

    test('warns when editable EVM token metadata is unverified', () {
      final coin = CoinModel.fromMap({
        'blockchainType': 'Ethereum',
        'coinType': 'ETH',
        'isContract': true,
        'canEdit': true,
      })..loadError = true;

      expect(shouldShowBalanceLoadWarning(coin), isTrue);
    });

    test('warns when a contract token has invalid decimals', () {
      final coin = CoinModel.fromMap({
        'blockchainType': 'Solana',
        'coinType': 'SOL',
        'isContract': true,
      })..loadError = true;

      expect(shouldShowBalanceLoadWarning(coin), isTrue);
    });

    test('does not warn after a successful refresh', () {
      final coin = CoinModel()..balance = BigInt.one;

      expect(shouldShowBalanceLoadWarning(coin), isFalse);
    });
  });

  group('fetchCoinBalance', () {
    test('keeps failed balance refresh marked as unavailable', () async {
      final coin = CoinModel()
        ..address = '0x0000000000000000000000000000000000000001';
      final wallet = _WalletAccess(hasBalanceError: true);

      final result = await fetchCoinBalance(coin, wallet);

      expect(result, isFalse);
      expect(coin.loadError, isTrue);
      expect(wallet.didRefresh, isTrue);
      expect(wallet.didCalculateBalance, isFalse);
    });

    test('clears the error only after a successful balance refresh', () async {
      final coin = CoinModel()
        ..address = '0x0000000000000000000000000000000000000001'
        ..loadError = true;
      final wallet = _WalletAccess(hasBalanceError: false);

      final result = await fetchCoinBalance(coin, wallet);

      expect(result, isTrue);
      expect(coin.loadError, isFalse);
      expect(wallet.didCalculateBalance, isTrue);
    });
  });

  group('address derivation', () {
    CoinModel evm(String coinType, {String blockchain = 'Ethereum'}) =>
        CoinModel.fromMap({
          'blockchainType': blockchain,
          'coinType': coinType,
          'path': {'legacy': "m/44'/60'/0'/0/0"},
        })..addrType = 'legacy';

    final wallet = _WalletAccess(
      hasBalanceError: false,
      info: WalletInfo(mnemonic: 'fixture mnemonic'),
    );

    test('EVM network unknown to native code derives as ETH', () async {
      final signer = _NativeSigner({'ETH'});
      final coin = evm('SCROLL');

      await buildCoinWallet(coin, wallet, trustdart: signer);

      expect(coin.address, '0xaddr-ETH');
      expect(coin.loadError, isFalse);
      // Same configured path, only the native symbol changes.
      expect(signer.calls, [
        ('SCROLL', "m/44'/60'/0'/0/0"),
        ('ETH', "m/44'/60'/0'/0/0"),
      ]);
    });

    test('networks native code recognises keep their own symbol', () async {
      final signer = _NativeSigner({'ETH', 'OP'});
      final coin = evm('OP');

      await buildCoinWallet(coin, wallet, trustdart: signer);

      expect(coin.address, '0xaddr-OP');
      expect(signer.calls.map((c) => c.$1), ['OP']);
    });

    test('non-EVM chains never fall back to ETH', () async {
      final signer = _NativeSigner({'ETH'});
      final coin = evm('STRK', blockchain: 'Starknet');

      await buildCoinWallet(coin, wallet, trustdart: signer);

      expect(coin.address, isNull);
      expect(coin.loadError, isTrue);
      expect(signer.calls.map((c) => c.$1), ['STRK']);
    });
  });
}

class _WalletAccess implements ICoinModelWalletAccess {
  _WalletAccess({required this.hasBalanceError, this.info});

  final bool hasBalanceError;
  final WalletInfo? info;
  bool didRefresh = false;
  bool didCalculateBalance = false;

  @override
  WalletInfo get walletInfo => info ?? (throw UnimplementedError());

  @override
  List<WalletInfo> get walletInfoList => throw UnimplementedError();

  @override
  void calculateBalanceWidthCoinModel() {
    didCalculateBalance = true;
  }

  @override
  Future<bool> getBalanceWithCoinModel(CoinModel coinModel) async =>
      hasBalanceError;

  @override
  void refresh() {
    didRefresh = true;
  }

  @override
  void setAddress(String key, Map<String, dynamic> value) {}
}

/// Native stand-in that, like the iOS plugin, only recognises some symbols.
class _NativeSigner extends Trustdart {
  _NativeSigner(this.known);

  final Set<String> known;
  final calls = <(String, String)>[];

  @override
  Future<Map> generateAddress(
    String coin,
    String path,
    String addressType, {
    String mnemonic = '',
    String passphrase = '',
    String pk = '',
    bool isImport = false,
    bool isTest = false,
    bool logFailure = true,
  }) async {
    calls.add((coin, path));
    return known.contains(coin) ? {'legacy': '0xaddr-$coin'} : {};
  }
}
