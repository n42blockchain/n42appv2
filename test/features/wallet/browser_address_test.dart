import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/utils/browser/browser_address.dart';

void main() {
  group('getBrowserAddress - explorer address detail pages', () {
    const address = '0xcA11bde05977b3631167028862bE2a173976CA11';

    test('EVM chains use the address path', () {
      const cases = <String, String>{
        'FLR': 'https://flare-explorer.flare.network/address/$address',
        'IOTX': 'https://iotexscan.io/address/$address',
        'OPBNB': 'https://opbnbscan.com/address/$address',
        'UNICHAIN': 'https://uniscan.xyz/address/$address',
        'TAIKO': 'https://taikoscan.io/address/$address',
        'IMX': 'https://explorer.immutable.com/address/$address',
        'WLD': 'https://worldscan.org/address/$address',
        'MON': 'https://monadscan.com/address/$address',
        'SEI': 'https://seiscan.io/address/$address',
        'RON': 'https://app.roninchain.com/address/$address',
        'BERA': 'https://berascan.com/address/$address',
        'HYPE': 'https://hyperevmscan.io/address/$address',
        'HBAR': 'https://hashscan.io/mainnet/address/$address',
        'NOVA': 'https://arbitrum-nova.blockscout.com/address/$address',
        'GNOSIS': 'https://gnosisscan.io/address/$address',
        'MNT': 'https://explorer.mantle.xyz/address/$address',
        'SCROLL': 'https://scrollscan.com/address/$address',
        'LINEA': 'https://lineascan.build/address/$address',
        'ZKSYNC': 'https://explorer.zksync.io/address/$address',
        'ADA': 'https://cardanoscan.io/address/$address',
        'NEAR': 'https://nearblocks.io/address/$address',
      };
      for (final entry in cases.entries) {
        expect(
          getBrowserAddress(entry.key, address, isTest: false),
          entry.value,
          reason: '${entry.key} should open its native explorer address page',
        );
      }
    });

    test('Cosmos chains use the Mintscan account path', () {
      const neutronAddress = 'neutron1eggmmczew7ekxyt8q2yx9032zuuhdjs3qqqq';
      const dydxAddress = 'dydx1eggmmczew7ekxyt8q2yx9032zuuhdjs3qqqq';
      expect(
        getBrowserAddress('NTRN', neutronAddress, isTest: false),
        'https://www.mintscan.io/neutron/account/$neutronAddress',
      );
      expect(
        getBrowserAddress('DYDX', dydxAddress, isTest: false),
        'https://www.mintscan.io/dydx/account/$dydxAddress',
      );

      const celestiaAddress =
          'celestia1eggmmczew7ekxyt8q2yx9032zuuhdjs3qqqqqqqqqq';
      const osmosisAddress = 'osmo1eggmmczew7ekxyt8q2yx9032zuuhdjs3qqqqqqqqqq';
      expect(
        getBrowserAddress('TIA', celestiaAddress, isTest: false),
        'https://www.mintscan.io/celestia/account/$celestiaAddress',
      );
      expect(
        getBrowserAddress('OSMO', osmosisAddress, isTest: false),
        'https://www.mintscan.io/osmosis/account/$osmosisAddress',
      );
    });

    test('MultiversX uses the accounts path', () {
      const egldAddress =
          'erd1u2pfn74tg6rdv6jesvjwqqym7z4xm5l088c45z7yl8ladf5uncse74xem';
      expect(
        getBrowserAddress('EGLD', egldAddress, isTest: false),
        'https://explorer.multiversx.com/accounts/$egldAddress',
      );
    });

    test('Other non-EVM chains use the account path', () {
      const stellarAddress =
          'GCB2Q2FT2F27NOV5Q755PVKEHV6LSX6ZLYH4Q7FZV5QGSO2V6ZLEFXMZ';
      const algoAddress =
          'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAY5HFKQ';
      const suiAddress =
          '0x7d20dcdb2bca4f508ea9613994683eb4e76e4c8691eaeb4cbe73e1d1e2e36bb';
      expect(
        getBrowserAddress('XLM', stellarAddress, isTest: false),
        'https://stellar.expert/explorer/public/account/$stellarAddress',
      );
      expect(
        getBrowserAddress('ALGO', algoAddress, isTest: false),
        'https://lora.algokit.io/mainnet/account/$algoAddress',
      );
      expect(
        getBrowserAddress('SUI', suiAddress, isTest: false),
        'https://suiscan.xyz/mainnet/account/$suiAddress',
      );
    });

    test('VeChain appends the network query parameter', () {
      expect(
        getBrowserAddress('VET', address, isTest: false),
        'https://explore.vechain.org/address/$address?network=mainnet',
      );
      expect(
        getBrowserAddress('VET', address, isTest: true),
        'https://explore-testnet.vechain.org/address/$address?network=testnet',
      );
    });

    test('INJ keeps the Injscan account path', () {
      const injAddress = 'inj14au322k9munkmx5wrchz9q30juf5wjgz2cfqku';
      expect(
        getBrowserAddress('INJ', injAddress, isTest: false),
        'https://injscan.com/account/$injAddress',
      );
    });
  });
}
