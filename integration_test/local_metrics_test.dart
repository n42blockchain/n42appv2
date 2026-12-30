import 'package:integration_test/integration_test.dart';

import '../test/core/analytics/diagnostics_test.dart' as diagnostics;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  diagnostics.main();
}
