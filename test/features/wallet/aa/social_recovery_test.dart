import 'package:flutter_test/flutter_test.dart';
import 'package:wallet/wallet.dart' show EthereumAddress;
import 'package:n42_wallet/features/wallet/aa/recovery/social_recovery.dart';
import 'package:web3dart/web3dart.dart';

void main() {
  String addr(int n) => '0x${n.toRadixString(16).padLeft(40, '0')}';
  final account = addr(99);
  final next = addr(100);
  final start = DateTime.utc(2025);
  RecoveryStatus status(
    List<String> ids, {
    int threshold = 2,
    int hours = 48,
  }) => RecoveryStatus(
    newOwnerAddress: next,
    confirmedGuardians: ids,
    threshold: threshold,
    initiatedAt: start,
    executeAfter: start.add(Duration(hours: hours)),
  );
  test('uses the configured guardians, threshold and time lock', () {
    final config = RecoveryConfig(
      guardians: [
        Guardian(address: addr(1), label: 'A'),
        Guardian(address: addr(2), label: 'B'),
      ],
      threshold: 2,
    );
    expect(status([addr(1), addr(2)]).canExecuteFor(config), isTrue);
    expect(status([addr(1), addr(3)]).canExecuteFor(config), isFalse);
    expect(status([addr(1)], threshold: 1).canExecuteFor(config), isFalse);
    expect(
      status([addr(1), addr(2)], hours: 47).canExecuteFor(config),
      isFalse,
    );
  });
  test(
    'recovery counts unique valid guardians and respects the minimum delay',
    () {
      expect(status([addr(10), addr(11)]).canExecute, isTrue);
      expect(
        status([addr(10), addr(10).replaceAll('a', 'A')]).canExecute,
        isFalse,
      );
      expect(status([addr(0), addr(2)]).canExecute, isFalse);
      expect(status([addr(1), '0x2']).canExecute, isFalse);
      expect(status([], threshold: 0).canExecute, isFalse);
      expect(status([addr(1), addr(2)], hours: 0).canExecute, isFalse);
    },
  );
  test('rejects invalid installation inputs before encoding', () {
    for (final id in ['0x1', addr(0), addr(2), 'bad']) {
      final config = RecoveryConfig(
        guardians: [
          Guardian(address: id, label: 'A'),
          Guardian(address: addr(2), label: 'B'),
        ],
        threshold: 2,
      );
      expect(SocialRecoveryService.validateConfig(config).isValid, isFalse);
      expect(
        () => SocialRecoveryService.buildInstallCalldata(
          config: config,
          smartAccountAddress: account,
          chainId: 94,
        ),
        throwsArgumentError,
      );
    }
  });
  test('ABI calls match the declared module interface', () {
    final calls = {
      'initiateRecovery': SocialRecoveryService.buildInitiateRecoveryCalldata(
        smartAccountAddress: account,
        newOwnerAddress: next,
      ),
      'confirmRecovery': SocialRecoveryService.buildConfirmRecoveryCalldata(
        smartAccountAddress: account,
      ),
      'executeRecovery': SocialRecoveryService.buildExecuteRecoveryCalldata(
        smartAccountAddress: account,
      ),
      'cancelRecovery': SocialRecoveryService.buildCancelRecoveryCalldata(
        smartAccountAddress: account,
      ),
    };
    for (final entry in calls.entries) {
      final args = [account, if (entry.key == 'initiateRecovery') next];
      final function = ContractFunction(entry.key, [
        for (final address in args)
          FunctionParameter(address, const AddressType()),
      ]);
      expect(
        entry.value,
        function.encodeCall(args.map(EthereumAddress.fromHex).toList()),
        reason: entry.key,
      );
    }
  });
  test('rejects truncated and zero addresses rather than padding them', () {
    for (final target in ['0x1', addr(0), '']) {
      expect(
        () => SocialRecoveryService.buildConfirmRecoveryCalldata(
          smartAccountAddress: target,
        ),
        throwsArgumentError,
      );
    }
  });
}
