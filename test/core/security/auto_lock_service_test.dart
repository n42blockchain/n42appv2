import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/security/auto_lock_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('background auto-lock is opt-in and gates until unlock', () async {
    final service = AutoLockService.instance;
    await service.load();
    expect(service.enabled.value, isFalse);
    expect(service.locked.value, isFalse);

    service.onBackground();
    expect(service.locked.value, isFalse);

    await service.setEnabled(true);
    expect(service.enabled.value, isTrue);
    service.onBackground();
    expect(service.locked.value, isTrue);

    service.unlock();
    expect(service.locked.value, isFalse);

    // Disabling clears an active lock and persists the choice.
    service.onBackground();
    await service.setEnabled(false);
    expect(service.locked.value, isFalse);
    await service.load();
    expect(service.enabled.value, isFalse);
  });
}
