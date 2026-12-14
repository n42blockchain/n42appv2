import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_chain_config.dart';
import 'package:n42_wallet/features/wallet/services/n42_registry.dart';

void main() {
  test('N42 mainnet and canonical labels', () {
    expect(EnsChainConfig.fromDomainName('alice.n42').chainId, 94);
    expect(N42Registry.label(' Alice.N42 '), 'alice');
    expect(N42Registry.label('a-1.n42'), 'a-1');
    for (final bad in [
      'a.n42',
      'abc.eth',
      'abc.n42.eth',
      'ab.c.n42',
      'xn--abc.n42',
      'abc-.n42',
      '-abc.n42',
      'аbc.n42',
      '${"a" * 33}.n42',
    ]) {
      expect(N42Registry.label(bad), isNull, reason: bad);
    }
  });
  test('no deployment never falls through to another name service', () async {
    expect(await N42Registry(address: '').lookup('alice.n42'), isNull);
  });
  const rpc = String.fromEnvironment('N42_LOCAL_TEST_RPC');
  if (rpc.isNotEmpty) {
    test('local chain registry reads', () async {
      final registry = N42Registry(rpc: rpc);
      const owner = String.fromEnvironment('N42_TEST_OWNER');
      expect(await registry.lookup('alice.n42'), owner);
      expect(await registry.lookup(owner, reverse: true), 'alice.n42');
      expect(await registry.lookup('nobody.n42'), isNull);
      expect(
        await N42Registry(rpc: rpc, address: owner).lookup('alice.n42'),
        isNull,
      );
    });
  }
}
