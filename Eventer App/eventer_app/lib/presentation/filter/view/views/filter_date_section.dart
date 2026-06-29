import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';

/// Time & Date section of the Filter bottom sheet.
///
/// Contains:
/// - Three quick-select chips: Today / Tomorrow / This week
/// - A "Choose from calendar" row that opens [showDateRangePicker]
///
/// Used in [FilterScreen] — Figma node 704:8095.
class FilterDateSection extends StatelessWidget {
  const FilterDateSection({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelect,
    this.onCalendarTap,
  });

  /// Quick-pick labels (e.g. ['Today', 'Tomorrow', 'This week']).
  final List<String> options;

  /// Currently selected quick-pick label.
  final String selected;

  /// Called when a chip is tapped.
  final ValueChanged<String> onSelect;

  /// Called when the calendar row is tapped.
  /// Defaults to opening [showDateRangePicker] if null.
  final VoidCallback? onCalendarTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(context.l10n.timeAndDate, style: AppTextStyles.h2),
        const SizedBox(height: 14),

        // Quick-pick chips
        Row(
          children: options.map((label) {
            final isActive = label == selected;
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: _DateChip(
                label: label,
                isActive: isActive,
                onTap: () => onSelect(label),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),

        // Calendar row
        _CalendarRow(
          onTap: onCalendarTap ??
              () => showDateRangePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate:
                        DateTime.now().add(const Duration(days: 365)),
                  ),
        ),
      ],
    );
  }
}

// ── Quick-pick chip ───────────────────────────────────────────────────────────

class _DateChip extends StatelessWidget {
  const _DateChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(AppDimens.radiusInput),
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.borderLight,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.body.copyWith(
            color: isActive ? AppColors.white : AppColors.textSecondary,
            fontWeight:
                isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

// ── Calendar row ──────────────────────────────────────────────────────────────

class _CalendarRow extends StatelessWidget {
  const _CalendarRow({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(AppDimens.radiusInput),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          children: [
            // Calendar icon tile
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.calendar_month_rounded,
                size: 20,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.l10n.chooseFromCalendar,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.primary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
