/// Asset path constants. All images use network URLs for dummy data;
/// local SVG/PNG asset paths are reserved for logos and icons.
abstract final class AppAssets {
  // ── Onboarding images (placeholder network URLs) ───────────────────────────
  static const String onboarding1 = 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800';
  static const String onboarding2 = 'https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?w=800';
  static const String onboarding3 = 'https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=800';

  // ── Placeholder event images ───────────────────────────────────────────────
  static const String eventPlaceholder1 = 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=400';
  static const String eventPlaceholder2 = 'https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?w=400';
  static const String eventPlaceholder3 = 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400';
  static const String eventPlaceholder4 = 'https://images.unsplash.com/photo-1429962714451-bb934ecdc4ec?w=400';
  static const String eventPlaceholder5 = 'https://images.unsplash.com/photo-1472653431158-6364773b2a56?w=400';
  static const String eventPlaceholder6 = 'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=400';

  // ── Avatar placeholders ────────────────────────────────────────────────────
  static const String avatarPlaceholder = 'https://i.pravatar.cc/150';

  // ── Google/Facebook logos (inline SVG strings used in auth screen) ─────────
  static const String googleLogoUrl = 'https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg';
}
