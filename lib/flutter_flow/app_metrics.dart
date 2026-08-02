import 'package:flutter/material.dart';

/// Layout tokens — spacing, corner radii and the single elevation shadow.
///
/// Everything derives from a 4pt base so vertical rhythm stays consistent and
/// no widget invents its own padding.
class AppMetrics {
  const AppMetrics._();

  // Spacing (4pt base).
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20; // default page padding
  static const double space24 = 24;

  static const EdgeInsets pagePadding = EdgeInsets.all(space20);
  static const double gridGutter = 14;

  // Corner radii.
  static const double radiusCard = 14;
  static const double radiusTile = 12;
  static const double radiusChip = 999; // fully rounded pills

  /// One soft shadow, applied to cards only. Everything else stays flat.
  static List<BoxShadow> softShadow(Color base) => [
        BoxShadow(
          color: base.withValues(alpha: 0.06),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];
}
