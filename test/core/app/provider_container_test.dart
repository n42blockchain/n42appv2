import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/di/injection.dart';
import 'package:n42_wallet/core/di/provider_container.dart';
import 'package:n42_wallet/main.dart' as app;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'startup and legacy consumers share one container until reset',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      addTearDown(resetDependencies);
      await configureDependencies(Env.dev, container: container);
      expect(providerContainer, same(container));
      expect(globalProviderContainer, same(container));
      expect(app.globalProviderContainer, same(container));

      await resetDependencies();
      expect(() => globalProviderContainer, throwsStateError);
      expect(() => providerContainer, throwsStateError);
    },
  );

  test('application code has no dependency on the entry point', () {
    final entryPoint = RegExp(
      r'''(?:import|export)\s+['"](?:package:n42_wallet/|(?:\.\./)*)main\.dart['"]''',
    );
    final violations = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) => entryPoint.hasMatch(file.readAsStringSync()))
        .map((file) => file.path);
    expect(violations, isEmpty);
  });
}
