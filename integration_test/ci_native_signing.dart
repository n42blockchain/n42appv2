// The signing fixtures have independent inputs and do not start the wallet UI.
// Run them in one simulator build instead of rebuilding the app per chain.
import 'native_aptos_signing_test.dart' as aptos;
import 'native_cardano_signing_test.dart' as cardano;
import 'native_near_signing_test.dart' as near;
import 'native_solana_signing_test.dart' as solana;
import 'native_stellar_signing_test.dart' as stellar;
import 'native_sui_signing_test.dart' as sui;

void main() {
  aptos.main();
  cardano.main();
  near.main();
  solana.main();
  stellar.main();
  sui.main();
}
