// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

// Helpers for Substrate (DOT / KSM / ACA) real-fee handling.
//
// Substrate fees cannot be computed before signing: `payment_queryInfo`
// requires a fully signed extrinsic. The UI therefore shows a conservative
// fixed estimate, and the exact `partialFee` is checked after signing but
// before broadcast.

/// Parse `partialFee` (in planck) from a `payment_queryInfo` JSON-RPC result.
///
/// Returns null when the payload is malformed; callers must fall back to the
/// fixed estimate rather than blocking the transfer.
BigInt? parsePartialFee(dynamic result) {
  if (result is! Map) return null;
  final raw = result['partialFee'];
  if (raw == null) return null;
  return BigInt.tryParse(raw.toString());
}

/// Final balance check using the real fee obtained after signing.
///
/// [estimateFee] is the fixed estimate used before signing. A null [realFee]
/// means the lookup failed, in which case the estimate is used so a network
/// hiccup cannot block a transfer. Returns false only when the account truly
/// cannot cover amount + fee; the caller must abort before broadcasting.
bool canBroadcastWithFee({
  required BigInt balance,
  required BigInt amount,
  required BigInt estimateFee,
  required BigInt? realFee,
}) {
  final fee = realFee ?? estimateFee;
  if (fee < BigInt.zero) return false;
  return amount + fee <= balance;
}
