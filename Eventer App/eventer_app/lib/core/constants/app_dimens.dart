/// Spacing, radius, and size tokens from the EventHub Figma file.
abstract final class AppDimens {
  // ── Screen ─────────────────────────────────────────────────────────────────
  static const double screenWidth = 375.0;
  static const double screenHeight = 812.0;

  // ── Padding / Margin ───────────────────────────────────────────────────────
  static const double pagePadding = 24.0;
  static const double pageHPadding = 24.0;
  static const double pageVPadding = 16.0;
  static const double cardPadding = 16.0;
  static const double sectionSpacing = 24.0;
  static const double itemSpacing = 16.0;
  static const double smallSpacing = 8.0;
  static const double tinySpacing = 4.0;

  // ── Corner Radii ───────────────────────────────────────────────────────────
  /// Large card (event card background). Measured: 18 px.
  static const double radiusCard = 18.0;
  /// Input fields, buttons. Measured: 12 px.
  static const double radiusInput = 12.0;
  /// Category image tiles. Measured: 10 px.
  static const double radiusCategoryTile = 10.0;
  /// Fully rounded pills / tags. Measured: 95 px.
  static const double radiusPill = 48.0;
  /// Avatar circles.
  static const double radiusAvatar = 24.0;

  // ── Component Heights ──────────────────────────────────────────────────────
  static const double buttonHeight = 56.0;
  static const double inputHeight = 56.0;
  static const double appBarHeight = 56.0;
  static const double bottomNavHeight = 72.0;
  static const double eventCardHeight = 112.0;
  static const double eventCardImageWidth = 79.0;
  static const double featuredCardHeight = 200.0;
  static const double categoryTileWidth = 79.0;
  static const double categoryTileHeight = 92.0;

  // ── Icon Sizes ─────────────────────────────────────────────────────────────
  static const double iconMd = 24.0;
  static const double iconSm = 16.0;
  static const double iconLg = 32.0;
  static const double avatarMd = 40.0;
  static const double avatarSm = 32.0;
  static const double avatarLg = 56.0;

  // ── Shadow ─────────────────────────────────────────────────────────────────
  static const double cardShadowBlur = 30.0;
  static const double cardShadowOffsetY = 8.0;
}
