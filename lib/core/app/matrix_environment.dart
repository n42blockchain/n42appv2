/// Compile-time Matrix service selection.
///
/// The existing service remains the default. A Ten24 build can opt in with
/// `--dart-define=N42_MATRIX_HOMESERVER=https://matrix.ten24.world`.
const String matrixHomeserver = String.fromEnvironment(
  'N42_MATRIX_HOMESERVER',
  defaultValue: 'https://m.si46.world',
);
