import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Star-rating badge displayed on event cards and detail screens.
/// [rating] is the numeric rating (0.0 – 5.0).
/// [showCount] optionally shows the review count next to the stars.
class RatingBadge extends StatelessWidget {
  const RatingBadge({
    super.key,
    required this.rating,
    this.reviewCount,
    this.iconSize = 14.0,
    this.fontSize = 12.0,
  });

  final double rating;
  final int? reviewCount;
  final double iconSize;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, color: AppColors.accentAmber, size: iconSize),
        const SizedBox(width: 3),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        if (reviewCount != null) ...
          [
            const SizedBox(width: 3),
            Text(
              '($reviewCount)',
              style: TextStyle(
                fontSize: fontSize,
                color: AppColors.textSecondary,
              ),
            ),
          ],
      ],
    );
  }
}
