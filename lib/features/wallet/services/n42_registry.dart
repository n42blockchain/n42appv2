import 'package:http/http.dart' as http;
import 'package:wallet/wallet.dart' show EthereumAddress;
import 'package:web3dart/web3dart.dart';

import 'ens_resolution_models.dart';

/// Read the native registry directly. Never interpret a missing registry as
/// availability or route a payment name through the Ethereum registrar.
class N42Registry {
  const N42Registry({
    this.address = const String.fromEnvironment(
      'N42_NS_REGISTRY',
      defaultValue: '0x54aFbbb54af01d7F3BbFB8Ed893B6cC651877d28',
    ),
    this.rpc = 'https://rpc.n42.world',
  });

  final String address;
  final String rpc;
  // contracts/n42ns, solc 0.8.30, Paris, optimizer 200
  static const _runtimeHash =
      '35ce32fbff5e77572794f76ce7b6300bea43fb5918fd5f82ba4b1c9f3f520e85';
  static final _abi = ContractAbi.fromJson('''[
    {"type":"function","name":"resolve","stateMutability":"view","inputs":[{"name":"label","type":"string"}],"outputs":[{"name":"","type":"address"}]},
    {"type":"function","name":"primary","stateMutability":"view","inputs":[{"name":"owner","type":"address"}],"outputs":[{"name":"","type":"string"}]}
  ]''', 'N42Registry');

  static String? label(String domain) {
    final raw = domain.trim();
    if (raw.codeUnits.any((unit) => unit > 127)) return null;
    final value = raw.toLowerCase();
    if (!RegExp(r'^[a-z0-9][a-z0-9-]{1,30}[a-z0-9]\.n42$').hasMatch(value) ||
        value.contains('--')) {
      return null;
    }
    return value.substring(0, value.length - 4);
  }

  Future<String?> lookup(String input, {bool reverse = false}) async {
    if (!EnsProtocolUtils.validEvmRecipient(address)) return null;
    if (reverse
        ? !EnsProtocolUtils.validEvmRecipient(input)
        : label(input) == null) {
      return null;
    }
    final transport = http.Client();
    final client = Web3Client(rpc, transport);
    try {
      return await _read(
        client,
        input,
        reverse,
      ).timeout(const Duration(seconds: 10));
    } catch (_) {
      return null;
    } finally {
      transport.close();
      await client.dispose();
    }
  }

  Future<String?> _read(Web3Client client, String input, bool reverse) async {
    if (await client.getChainId() != BigInt.from(94)) return null;
    final target = EthereumAddress.fromHex(address);
    if (bytesToHex(keccak256(await client.getCode(target))) != _runtimeHash) {
      return null;
    }
    final contract = DeployedContract(_abi, target);
    Future<dynamic> read(String method, Object arg) async => (await client.call(
      contract: contract,
      function: contract.function(method),
      params: [arg],
    )).single;

    final name = reverse
        ? await read('primary', EthereumAddress.fromHex(input)) as String
        : label(input)!;
    if (label('$name.n42') != name) return null;
    final owner = (await read('resolve', name) as EthereumAddress).with0x;
    if (!EnsProtocolUtils.validEvmRecipient(owner)) return null;
    if (reverse) return owner == input.toLowerCase() ? '$name.n42' : null;
    return owner;
  }
}
