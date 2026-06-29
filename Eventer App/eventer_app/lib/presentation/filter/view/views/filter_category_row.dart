import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'filter_models.dart';

/// Horizontally scrollable row of category circles.
///
/// Each item is a circle icon + label beneath.
/// Active categories are filled with [AppColors.primary].
///
/// Used in [FilterScreen] — Figma node 704:8095.
class FilterCategoryRow extends StatelessWidget {
  const FilterCategoryRow({
    super.key,
    required this.categories,
    required this.selected,
    required this.onToggle,
  });

  /// Full list of available categories to display.
  final List<FilterCategoryOption> categories;

  /// Set of currently selected category labels.
  final Set<String> selected;

  /// Called when the user taps a category; passes the toggled label.
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 20),
        itemBuilder: (_, i) {
          final cat = categories[i];
          final isSelected = selected.contains(cat.label);
          return _CategoryItem(
            option: cat,
            isSelected: isSelected,
            onTap: () => onToggle(cat.label),
          );
        },
      ),
    );
  }
}

// ── Single category circle ────────────────────────────────────────────────────

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final FilterCategoryOption option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Circle icon
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? AppColors.primary
                  : AppColors.backgroundLight,
              border: isSelected
                  ? null
                  : Border.all(color: AppColors.borderLight, width: 1),
            ),
            child: Icon(
              option.icon,
              size: 26,
              color: isSelected ? AppColors.white : AppColors.iconGray,
            ),
          ),
          const SizedBox(height: 6),
          // Label
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 12,
              fontWeight:
                  isSelected ? FontWeight.w700 : FontWeight.w400,
              color: isSelected
                  ? AppColors.textPrimary
                  : AppColors.textSecondary,
            ),
            child: Text(option.label),
          ),
        ],
      ),
    );
  }
}
