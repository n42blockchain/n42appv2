import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/security/tx_simulation_result.dart';
import 'package:n42_wallet/features/wallet/services/asset_change_tracer.dart';
import 'package:n42_wallet/features/widgets/tx_simulation_card.dart';

const _me = '0x93e5769b7c1a452dd4686e802ca49abb132f1d94';
const _them = '0x8157ac6f0c0eb1f465d14f62917e151637ee47cc';
const _usdc = '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';
const _nft = '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d';

String _t(String a) => '0x${a.substring(2).padLeft(64, '0')}';
String _w(int v) => '0x${v.toRadixString(16).padLeft(64, '0')}';

Map<String, dynamic> _erc20(String token, String from, String to, int v) => {
  'address': token,
  'topics': [AssetChangeTracer.transferTopic, _t(from), _t(to)],
  'data': _w(v),
};

void main() {
  test('nets fungible transfers for the owner only', () {
    final net = AssetChangeTracer.netTransfers([
      _erc20(_usdc, _me, _them, 500), // out
      _erc20(_usdc, _them, _me, 200), // back in
      _erc20(_usdc, _them, '0x${'1' * 40}', 999), // unrelated
      _erc20(AssetChangeTracer.nativePseudoToken, _me, _them, 7), // native out
    ], _me);
    expect(net.fungible[_usdc], BigInt.from(-300));
    expect(net.fungible[AssetChangeTracer.nativePseudoToken], BigInt.from(-7));
    expect(net.fungible, hasLength(2));
  });

  test('a balanced round trip disappears', () {
    final net = AssetChangeTracer.netTransfers([
      _erc20(_usdc, _me, _them, 5),
      _erc20(_usdc, _them, _me, 5),
    ], _me);
    expect(net.fungible, isEmpty);
  });

  test('ERC-721 transfers are tracked by token id', () {
    final net = AssetChangeTracer.netTransfers([
      {
        'address': _nft,
        'topics': [AssetChangeTracer.transferTopic, _t(_me), _t(_them), _w(42)],
        'data': '0x',
      },
    ], _me);
    expect(net.nfts.single, (_nft, BigInt.from(42), -1));
  });

  test('changes are formatted with sign, decimals and NFT id', () {
    expect(
      formatAssetChange(
        AssetChange(
          asset: _usdc,
          symbol: 'USDC',
          decimals: 6,
          amount: BigInt.from(-1500000),
        ),
      ),
      '-1.5 USDC',
    );
    expect(
      formatAssetChange(
        AssetChange(
          asset: _nft,
          symbol: 'BAYC',
          decimals: 0,
          amount: BigInt.one,
          tokenId: BigInt.from(42),
        ),
      ),
      '+1 BAYC #42',
    );
  });
}
