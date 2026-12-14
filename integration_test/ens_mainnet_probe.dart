// Opt-in, read-only smoke test. Use a disposable simulator and the proxy build settings.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/services/ens_service.dart';
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  if (!kDebugMode) return;
  WidgetsFlutterBinding.ensureInitialized();
  final result = File(
    '${(await getApplicationDocumentsDirectory()).path}/ens-probe.txt',
  );
  final status = ValueNotifier<String>('Starting');
  runApp(
    MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: ValueListenableBuilder<String>(
              valueListenable: status,
              builder: (_, text, _) => Text(text),
            ),
          ),
        ),
      ),
    ),
  );
  final passed = <String>[];
  void check(String method, bool ok) {
    if (!ok) throw StateError(method);
    passed.add(method);
    status.value = 'ENS · ${passed.length}/9\n${passed.join('\n')}';
  }

  const name = 'vitalik.eth';
  const address = '0xd8da6bf26964af9d7eed9e03e53415d37aa96045';
  const candidate = 'n42walletsmoketest042.eth';
  final service = EnsService();
  final registry = EnsRegistrationService();
  try {
    check(
      'resolve',
      (await service.resolveName(name)).address?.toLowerCase() == address,
    );
    check('reverse', await service.resolveAddress(address) == name);
    check('avatar', (await service.getAvatar(name))?.isNotEmpty == true);
    check(
      'text',
      (await service.getTextRecords(name))?.avatar?.isNotEmpty == true,
    );
    final existing = await registry.checkAvailability(name);
    check(
      'registered',
      existing.error == null &&
          !existing.isAvailable &&
          existing.expiresAt != null,
    );
    check(
      'available',
      (await registry.checkAvailability(candidate)).isAvailable,
    );
    final price = await registry.getPrice(candidate, 1);
    check('USDC', !price.error && (price.data as EnsPrice).baseUnits != null);
    final owned = await registry.getOwnedNames(address);
    check(
      'owned',
      !owned.error && (owned.data as List<OwnedEns>).any((e) => e.name == name),
    );
    final sub = await registry.getSubdomains(name);
    check(
      'subdomains',
      !sub.error &&
          (sub.data as List<SubdomainInfo>).any(
            (e) => e.fullName.endsWith('.$name'),
          ),
    );
    await result.writeAsString('PASS ${passed.join(",")}');
  } catch (e) {
    status.value = 'Failed after ${passed.length}';
    await result.writeAsString(
      'FAIL ${e.runtimeType} after ${passed.join(",")}',
    );
  }
}
