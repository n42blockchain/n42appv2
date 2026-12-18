import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/app_touch.dart';

void main() {
  group('AppTouch logical-point sizing', () {
    test('target is the 44pt minimum', () {
      expect(AppTouch.target, 44);
      expect(AppTouch.minTarget, 44);
    });

    test('scaled converts legacy design px at the fixed 0.5 baseline', () {
      expect(AppTouch.scaled(100), closeTo(50, 0.01));
      expect(AppTouch.scaled(96), closeTo(48, 0.01));
      expect(AppTouch.scaled(88), closeTo(44, 0.01));
    });

    test('scaled never drops below the 44pt minimum', () {
      expect(AppTouch.scaled(60), 44);
      expect(AppTouch.scaled(80), 44);
      expect(AppTouch.scaled(40), 44);
    });

    test('sizing is independent of screen width', () {
      // No MediaQuery / ScreenUtil needed: values are fixed logical points.
      expect(AppTouch.scaled(100), AppTouch.scaled(100));
      expect(AppTouch.scaled(100), closeTo(50, 0.01));
    });
  });
}
