import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Text style tokens extracted from the EventHub Figma file.
/// Font: "Airbnb Cereal App" (proprietary) → substituted with Nunito
/// (same x-height, rounded geometry, similar weights). Swap the
/// [_base] getter to your bundled font once the typeface is licensed.
abstract final class AppTextStyles {
  static TextStyle get _base => GoogleFonts.nunito();

  // ── Display ────────────────────────────────────────────────────────────────
  /// App-name logotype. Figma: 35 px / w400 / #37364A
  static TextStyle get appName => _base.copyWith(
        fontSize: 35,
        fontWeight: FontWeight.w400,
        color: AppColors.textDarkAlt,
        letterSpacing: 0,
      );

  // ── Headings ───────────────────────────────────────────────────────────────
  /// Screen titles ("Sign in"). Figma: 24 px / w400
  static TextStyle get h1 => _base.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
      );

  /// Section headings ("Nearby You"). Figma: 18 px / w500
  static TextStyle get h2 => _base.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  // ── Body ───────────────────────────────────────────────────────────────────
  /// Event title cards. Figma: 15 px / w500
  static TextStyle get bodyLarge => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  /// Standard body / button text. Figma: 14 px / w400
  static TextStyle get body => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
      );

  /// Secondary / meta body. Figma: 13 px / w400 / textSecondary
  static TextStyle get bodySmall => _base.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      );

  // ── Labels ─────────────────────────────────────────────────────────────────
  /// Date/time chips — uppercase. Figma: 12 px / w400 / primary
  static TextStyle get labelDate => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.primary,
        letterSpacing: 0,
      );

  /// "See All" link. Figma: 14 px / w400 / textSecondary
  static TextStyle get labelSeeAll => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      );

  /// Divider label ("OR"). Figma: 16 px / w500 / dividerGray
  static TextStyle get labelOr => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.dividerGray,
      );

  // ── Button ─────────────────────────────────────────────────────────────────
  /// Primary / secondary button text. Figma: 16 px / w400 / white
  static TextStyle get button => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      );

  static TextStyle get buttonOutlined => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  // ── Input ──────────────────────────────────────────────────────────────────
  /// Input placeholder / hint. Figma: 14 px / #747688
  static TextStyle get inputHint => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      );

  static TextStyle get inputValue => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
      );
}
