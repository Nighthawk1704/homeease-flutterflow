import 'package:flutter/material.dart';

/// Design tokens for HomeEase, exposed the FlutterFlow way via
/// `FlutterFlowTheme.of(context)`.
///
/// Colours and typography live here and nowhere else — call sites read named
/// tokens (`primary`, `titleMedium`, …) rather than raw hex or font sizes, so
/// the whole app restyles from one file.
abstract class FlutterFlowTheme {
  static FlutterFlowTheme of(BuildContext context) => _HomeEaseTheme();

  // Brand
  late Color primary;
  late Color primaryAccent; // tinted primary for containers
  late Color secondary; // warm amber, used for price emphasis

  // Surfaces
  late Color primaryBackground; // page background
  late Color secondaryBackground; // cards / sheets

  // Text
  late Color primaryText;
  late Color secondaryText;

  // Utility
  late Color alternate; // hairline borders / dividers
  late Color error;
  late Color success;

  // Per-service accent tints (muted, ~background for icon chips).
  Color serviceTint(String service);

  // Typography — filled in by the concrete theme.
  TextStyle get displaySmall;
  TextStyle get headlineMedium;
  TextStyle get titleMedium;
  TextStyle get bodyMedium;
  TextStyle get labelMedium;
}

class _HomeEaseTheme extends FlutterFlowTheme {
  _HomeEaseTheme() {
    primary = const Color(0xFF12695F); // deep teal — trust, not default blue
    primaryAccent = const Color(0xFFE3EFED);
    secondary = const Color(0xFFF4A340); // warm amber

    primaryBackground = const Color(0xFFF7F6F3); // warm off-white
    secondaryBackground = const Color(0xFFFFFFFF);

    primaryText = const Color(0xFF14181B);
    secondaryText = const Color(0xFF57636C);

    alternate = const Color(0xFFE6E4E0);
    error = const Color(0xFFE5484D);
    success = const Color(0xFF2E7D5B);
  }

  @override
  Color serviceTint(String service) {
    switch (service.toLowerCase()) {
      case 'cleaning':
        return const Color(0xFFE3EFED); // teal
      case 'plumbing':
        return const Color(0xFFE4EDF6); // blue
      case 'electrical':
        return const Color(0xFFFBEEDD); // amber
      case 'babysitting':
        return const Color(0xFFF7E7EA); // rose
      default:
        return primaryAccent;
    }
  }

  // Placeholder styles until the Plus Jakarta Sans scale lands in the next
  // commit. Kept as plain Material styles so the app still compiles.
  @override
  TextStyle get displaySmall =>
      const TextStyle(fontSize: 28, fontWeight: FontWeight.w600);
  @override
  TextStyle get headlineMedium =>
      const TextStyle(fontSize: 22, fontWeight: FontWeight.w600);
  @override
  TextStyle get titleMedium =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
  @override
  TextStyle get bodyMedium =>
      const TextStyle(fontSize: 14, fontWeight: FontWeight.w400);
  @override
  TextStyle get labelMedium =>
      const TextStyle(fontSize: 12, fontWeight: FontWeight.w500);
}
