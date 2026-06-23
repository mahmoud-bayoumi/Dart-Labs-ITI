import 'package:flutter/material.dart';

/// All colour tokens extracted directly from the EventHub Figma file
/// (file key CgUIgt2TunkiRVsXUJw6Us, canvas 696-23686) via the Figma REST API.
abstract final class AppColors {
  // ── Brand ──────────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF5669FF);
  static const Color primaryDark = Color(0xFF3D56F0);
  static const Color primaryDeep = Color(0xFF3F38DD);

  // ── Text ───────────────────────────────────────────────────────────────────
  /// Near-black; used for primary headings and body.
  static const Color textPrimary = Color(0xFF120D26);
  /// Slightly lighter near-black used for the app-name logotype.
  static const Color textDarkAlt = Color(0xFF37364A);
  /// Darkest heading variant.
  static const Color textVeryDark = Color(0xFF0D0C26);
  /// Secondary text — metadata, labels.
  static const Color textSecondary = Color(0xFF747688);
  /// Tertiary text — sub-labels.
  static const Color textTertiary = Color(0xFF706E8F);

  // ── Neutral / Structural ───────────────────────────────────────────────────
  static const Color dividerGray = Color(0xFF9D9898);
  static const Color borderLight = Color(0xFFD8D8D8);
  static const Color iconGray = Color(0xFF979797);
  static const Color white = Color(0xFFFFFFFF);

  // ── Backgrounds ────────────────────────────────────────────────────────────
  /// Default screen background.
  static const Color background = Color(0xFFFFFFFF);
  /// Slightly tinted surface (Filter, Invite Friend screens).
  static const Color backgroundLight = Color(0xFFF6F7FB);
  /// Very light grey surface (Map View).
  static const Color backgroundGrey = Color(0xFFF9F9F9);

  // ── Accent ─────────────────────────────────────────────────────────────────
  static const Color accentAmber = Color(0xFFFFCC6C);

  // ── Utility ────────────────────────────────────────────────────────────────
  /// Card shadow colour (use with opacity 0.06).
  static const Color cardShadowBase = Color(0xFF505588);
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
}
