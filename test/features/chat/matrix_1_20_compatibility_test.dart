import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:matrix/matrix.dart' as matrix;
import 'package:n42_chat/src/core/utils/matrix_utils.dart';

void main() {
  late matrix.Client client;

  setUp(() {
    client = matrix.Client('matrix-1-20-compatibility');
    client.homeserver = Uri.parse('https://matrix.example');
    client.accessToken = 'synthetic-access-token';
  });

  tearDown(() async {
    await client.dispose();
  });

  test('builds authenticated media URLs without access tokens in the URL', () {
    final download = MatrixUtils.getMediaDownloadUrl(
      'mxc://media.example/file-123',
      client: client,
    );
    final preview = MatrixUtils.getMediaPreviewUrl(
      'mxc://media.example/file-123',
      client: client,
    );

    expect(download, isNotNull);
    expect(preview, isNotNull);
    expect(Uri.parse(download!).queryParameters, isEmpty);
    expect(Uri.parse(preview!).queryParameters, isNotEmpty);
    expect(download, isNot(contains('access_token')));
    expect(preview, isNot(contains('access_token')));
    expect(
      MatrixUtils.buildAuthenticatedMediaHeaders(download, client: client),
      {'Authorization': 'Bearer synthetic-access-token'},
    );
  });

  test('does not attach a Matrix token to a different origin', () {
    expect(
      MatrixUtils.buildAuthenticatedMediaHeaders(
        'https://media.example/_matrix/media/v3/download/example/file',
        client: client,
      ),
      isEmpty,
    );
  });
}
