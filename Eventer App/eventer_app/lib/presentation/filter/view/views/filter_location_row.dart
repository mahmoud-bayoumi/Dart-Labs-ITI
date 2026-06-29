import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';

/// Location tile for the Filter bottom sheet.
///
/// Displays a pin icon tile + the current location text + a right chevron.
/// Tapping the row invokes [onTap] (e.g., open a place picker).
///
/// Used in [FilterScreen] — Figma node 704:8095.
class FilterLocationRow extends StatelessWidget {
  const FilterLocationRow({
    super.key,
    required this.location,
    this.onTap,
  });

  /// The currently selected location string to display.
  final String location;

  /// Callback when the row is tapped (e.g., open a location picker).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(context.l10n.location, style: AppTextStyles.h2),
        const SizedBox(height: 14),
        // Location tile
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(AppDimens.radiusInput),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Row(
              children: [
                // Pin icon tile
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECEDFF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.location_on_rounded,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                // Location text
                Expanded(
                  child: Text(
                    location,
                    style: AppTextStyles.body,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Right chevron
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
