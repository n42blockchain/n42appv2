import 'package:flutter_riverpod/flutter_riverpod.dart';

ProviderContainer? _container;

/// Shared by the startup scope and legacy callers outside the widget tree.
ProviderContainer get globalProviderContainer {
  final container = _container;
  if (container == null) {
    throw StateError(
      'ProviderContainer not initialized. Call configureDependencies() first.',
    );
  }
  return container;
}

set globalProviderContainer(ProviderContainer container) =>
    _container = container;

/// The owner remains responsible for disposing the container.
void resetProviderContainer() => _container = null;
