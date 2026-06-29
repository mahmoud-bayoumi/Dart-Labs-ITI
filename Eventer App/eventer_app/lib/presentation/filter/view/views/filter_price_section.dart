import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';

/// Price range section for the Filter bottom sheet.
///
/// Displays:
/// - A header row: "Select price range" (title) + "$min–$max" label
/// - An animated histogram (decorative bars, Figma-matched)
/// - A [RangeSlider] with custom arrow-head thumbs
///
/// Used in [FilterScreen] — Figma node 704:8095.
class FilterPriceSection extends StatelessWidget {
  const FilterPriceSection({
    super.key,
    required this.range,
    required this.onChanged,
    this.min = 0,
    this.max = 200,
  });

  /// Current selected range values.
  final RangeValues range;

  /// Called whenever the slider changes.
  final ValueChanged<RangeValues> onChanged;

  /// Minimum selectable price (default 0).
  final double min;

  /// Maximum selectable price (default 200).
  final double max;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.l10n.selectPriceRange, style: AppTextStyles.h2),
            Text(
              '\$${range.start.round()}–\$${range.end.round()}',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Histogram bars
        FilterPriceHistogram(range: range, min: min, max: max),

        // Range slider
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.borderLight,
            thumbColor: AppColors.white,
            overlayColor: AppColors.primary.withValues(alpha: 0.12),
            rangeThumbShape: const FilterArrowRangeThumbShape(),
            trackHeight: 2,
            rangeValueIndicatorShape:
                const RectangularRangeSliderValueIndicatorShape(),
          ),
          child: RangeSlider(
            values: range,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// ── Histogram ─────────────────────────────────────────────────────────────────

/// Animated bar histogram shown above the price range slider.
/// Bars within the selected range are highlighted in primary colour.
class FilterPriceHistogram extends StatelessWidget {
  const FilterPriceHistogram({
    super.key,
    required this.range,
    this.min = 0,
    this.max = 200,
  });

  final RangeValues range;
  final double min;
  final double max;

  static const _heights = [
    0.20, 0.40, 0.35, 0.55, 0.70, 0.90, 0.80, 0.65, 0.75, 0.85,
    0.60, 0.50, 0.40, 0.45, 0.30, 0.25, 0.35, 0.50, 0.70, 0.65,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(_heights.length, (i) {
          final pos = min + (i / _heights.length) * (max - min);
          final isInRange = pos >= range.start && pos <= range.end;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1.5),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: 52 * _heights[i],
                decoration: BoxDecoration(
                  color: isInRange
                      ? AppColors.primary.withValues(alpha: 0.28)
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ── Arrow-head thumb shape for the range slider ───────────────────────────────

/// Custom thumb that renders a circle with left–right arrows inside,
/// matching the Figma filter screen slider thumb exactly.
class FilterArrowRangeThumbShape extends RangeSliderThumbShape {
  const FilterArrowRangeThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      const Size(28, 28);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = false,
    bool? isOnTop,
    TextDirection? textDirection,
    required SliderThemeData sliderTheme,
    Thumb? thumb,
    bool? isPressed,
  }) {
    _drawThumb(context.canvas, center);
  }

  static void _drawThumb(Canvas canvas, Offset center) {
    // Drop shadow
    canvas.drawCircle(
      center + const Offset(0, 2),
      14,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.12)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );

    // White fill
    canvas.drawCircle(center, 13, Paint()..color = AppColors.white);

    // Border
    canvas.drawCircle(
      center,
      13,
      Paint()
        ..color = AppColors.borderLight
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // Left–right arrows
    final arrow = Paint()
      ..color = AppColors.textSecondary
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    // ← left arrowhead
    canvas.drawLine(
        center + const Offset(-5.5, -3.5),
        center + const Offset(-8.5, 0),
        arrow);
    canvas.drawLine(
        center + const Offset(-8.5, 0),
        center + const Offset(-5.5, 3.5),
        arrow);

    // → right arrowhead
    canvas.drawLine(
        center + const Offset(5.5, -3.5),
        center + const Offset(8.5, 0),
        arrow);
    canvas.drawLine(
        center + const Offset(8.5, 0),
        center + const Offset(5.5, 3.5),
        arrow);
  }
}
