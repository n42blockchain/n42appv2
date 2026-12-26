// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// ─── Color palette for pie slices ────────────────────────────────────────────

const portfolioSliceColors = [
  Color(0xFF1976F9), // blue
  Color(0xFF22C55E), // green
  Color(0xFFFF9800), // orange
  Color(0xFF9333EA), // purple
  Color(0xFFEF4444), // red
  Color(0xFF00BCD4), // cyan
  Color(0xFFFACC15), // yellow
  Color(0xFFEC4899), // pink
  Color(0xFF10B981), // emerald
  Color(0xFF6366F1), // indigo
  Color(0xFF8A9AAC), // slate (Others)
];

// ─── Data model ──────────────────────────────────────────────────────────────

class CoinRecord {
  final String symbol;
  final String name;
  final String icon;
  final double value;
  final double percentage;

  const CoinRecord({
    required this.symbol,
    required this.name,
    required this.icon,
    required this.value,
    required this.percentage,
  });

  @override
  bool operator ==(Object other) =>
      other is CoinRecord &&
      other.symbol == symbol &&
      other.name == name &&
      other.icon == icon &&
      other.value == value &&
      other.percentage == percentage;

  @override
  int get hashCode => Object.hash(symbol, name, icon, value, percentage);
}

/// What the page shows of the wallet. Compared by value, so the many wallet
/// notifications that change none of it do not rebuild the page.
class PortfolioSnapshot {
  const PortfolioSnapshot({required this.records, required this.evmAddress});

  /// Sorted by value, highest first; a value of 0 means no price is known.
  final List<CoinRecord> records;
  final String? evmAddress;

  @override
  bool operator ==(Object other) =>
      other is PortfolioSnapshot &&
      other.evmAddress == evmAddress &&
      listEquals(other.records, records);

  @override
  int get hashCode => Object.hash(evmAddress, Object.hashAll(records));
}

// ─── Formatting utilities ─────────────────────────────────────────────────────

final _oCcy = NumberFormat('#,##0.00', 'en_US');

String fmtUsd(double v) {
  if (v < 0) return '-${fmtUsd(-v)}';
  if (v >= 1e9) return '\$${(v / 1e9).toStringAsFixed(2)}B';
  if (v >= 1e6) return '\$${(v / 1e6).toStringAsFixed(2)}M';
  return '\$${_oCcy.format(v)}';
}

String fmtPnl(double v) => '${v >= 0 ? '+' : ''}${fmtUsd(v)}';

String fmtPercent(double v) => '${v >= 0 ? '+' : ''}${v.toStringAsFixed(2)}%';

/// 24h gain of a holding worth [value] now after a change of [pct] percent.
double calcPnl(double value, double pct) =>
    pct <= -100 ? 0 : value - value / (1 + pct / 100);
