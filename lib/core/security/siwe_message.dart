// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

/// Sign-In with Ethereum (EIP-4361) message.
///
/// Parsing is deliberately strict about the header lines that carry security
/// meaning (domain, address) and lenient about optional fields, so that a
/// message which merely *looks* like a login never gets the login treatment.
class SiweMessage {
  const SiweMessage({
    required this.domain,
    required this.address,
    this.scheme,
    this.statement,
    this.uri,
    this.version,
    this.chainId,
    this.nonce,
    this.issuedAt,
    this.expirationTime,
    this.notBefore,
  });

  /// `host[:port]` the user is asked to sign in to.
  final String domain;
  final String address;
  final String? scheme;
  final String? statement;
  final String? uri;
  final String? version;
  final int? chainId;
  final String? nonce;
  final DateTime? issuedAt;
  final DateTime? expirationTime;
  final DateTime? notBefore;

  static const _header = ' wants you to sign in with your Ethereum account:';

  /// Parses [text] as EIP-4361, or returns null when it is not one.
  static SiweMessage? tryParse(String text) {
    final lines = text.replaceAll('\r\n', '\n').split('\n');
    if (lines.length < 2 || !lines[0].endsWith(_header)) return null;

    var authority = lines[0].substring(0, lines[0].length - _header.length);
    String? scheme;
    final schemeSep = authority.indexOf('://');
    if (schemeSep > 0) {
      scheme = authority.substring(0, schemeSep);
      authority = authority.substring(schemeSep + 3);
    }
    if (authority.isEmpty || authority.contains(RegExp(r'[\s/]'))) {
      return null;
    }
    final address = lines[1].trim();
    if (!RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(address)) return null;

    final fields = <String, String>{};
    String? statement;
    for (var i = 2; i < lines.length; i++) {
      final line = lines[i];
      final sep = line.indexOf(': ');
      final key = sep > 0 ? line.substring(0, sep) : null;
      if (key != null && _knownFields.contains(key)) {
        fields.putIfAbsent(key, () => line.substring(sep + 2).trim());
      } else if (statement == null &&
          line.trim().isNotEmpty &&
          fields.isEmpty &&
          line != 'Resources:') {
        statement = line.trim();
      }
    }

    return SiweMessage(
      domain: authority,
      address: address,
      scheme: scheme,
      statement: statement,
      uri: fields['URI'],
      version: fields['Version'],
      chainId: int.tryParse(fields['Chain ID'] ?? ''),
      nonce: fields['Nonce'],
      issuedAt: DateTime.tryParse(fields['Issued At'] ?? ''),
      expirationTime: DateTime.tryParse(fields['Expiration Time'] ?? ''),
      notBefore: DateTime.tryParse(fields['Not Before'] ?? ''),
    );
  }

  static const _knownFields = {
    'URI',
    'Version',
    'Chain ID',
    'Nonce',
    'Issued At',
    'Expiration Time',
    'Not Before',
    'Request ID',
  };

  /// Whether this message names the site at [origin] (e.g.
  /// `https://app.example.org`). Host and port must match exactly; a
  /// subdomain or look-alike of the requesting site does not count.
  bool matchesOrigin(String origin) {
    final uri = Uri.tryParse(origin);
    if (uri == null || uri.host.isEmpty) return false;
    final claimed = Uri.tryParse('${scheme ?? 'https'}://$domain');
    if (claimed == null ||
        claimed.userInfo.isNotEmpty ||
        claimed.path.isNotEmpty ||
        claimed.hasQuery ||
        claimed.hasFragment) {
      return false;
    }
    return claimed.scheme == uri.scheme &&
        claimed.host == uri.host &&
        claimed.port == uri.port;
  }
}
