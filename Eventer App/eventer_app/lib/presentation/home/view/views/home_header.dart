import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_locale_notifier.dart';
import 'package:eventer_app/presentation/filter/view/filter_screen.dart';
import 'package:eventer_app/presentation/home/view/views/category_pill.dart';
import 'package:flutter/material.dart';

/// Home screen header: purple app bar with location + bell, the search and
/// Filters pills, and the horizontally scrollable category chips.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  final String selectedCategoryId;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Purple top bar
        Container(
          color: AppColors.primary,
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            right: 16,
            bottom: 12,
          ),
          child: Column(
            children: [
              // Row: hamburger + location + bell
              Row(
                children: [
                  // Hamburger
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(
                      Icons.menu_rounded,
                      color: AppColors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Location
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Current Location ▼',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.white.withValues(alpha: 0.7),
                            fontSize: 11,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          'Cairo, Egypt',
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  // Language toggle icon
                  ListenableBuilder(
                    listenable: AppLocaleNotifier.instance,
                    builder: (_, __) {
                      final isAr = AppLocaleNotifier.instance.isArabic;
                      return GestureDetector(
                        onTap: () => _showLangSheet(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              isAr ? 'AR' : 'EN',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  // Bell
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.notifications,
                        ),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.notifications_outlined,
                            color: AppColors.white,
                            size: 22,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF4C60),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Search bar
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(
                            AppDimens.radiusPill,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              color: AppColors.textSecondary,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text('Search...', style: AppTextStyles.inputHint),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Filters pill
                  GestureDetector(
                    onTap: () => FilterScreen.show(context),
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(
                          AppDimens.radiusPill,
                        ),
                        border: Border.all(
                          color: AppColors.white.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.tune_rounded,
                            color: AppColors.white,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Filters',
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // ── Category chips row ────────────────────────────────────────────
        Container(
          color: AppColors.primary,
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.pagePadding,
                ),
                children: [
                  CategoryPill(
                    id: 'sport',
                    label: 'Sports',
                    icon: Icons.sports_basketball_outlined,
                    color: const Color(0xFFFF4C60),
                    isSelected: selectedCategoryId == 'sport',
                    onTap: () => onCategorySelected('sport'),
                  ),
                  const SizedBox(width: 12),
                  CategoryPill(
                    id: 'music',
                    label: 'Music',
                    icon: Icons.music_note_rounded,
                    color: const Color(0xFFFF8C42),
                    isSelected: selectedCategoryId == 'music',
                    onTap: () => onCategorySelected('music'),
                  ),
                  const SizedBox(width: 12),
                  CategoryPill(
                    id: 'food',
                    label: 'Food',
                    icon: Icons.restaurant_menu_rounded,
                    color: const Color(0xFF1DC56B),
                    isSelected: selectedCategoryId == 'food',
                    onTap: () => onCategorySelected('food'),
                  ),
                  const SizedBox(width: 12),
                  CategoryPill(
                    id: 'art',
                    label: 'Art',
                    icon: Icons.palette_outlined,
                    color: const Color(0xFF9747FF),
                    isSelected: selectedCategoryId == 'art',
                    onTap: () => onCategorySelected('art'),
                  ),
                  const SizedBox(width: 12),
                  CategoryPill(
                    id: 'workshop',
                    label: 'Tech',
                    icon: Icons.computer_outlined,
                    color: const Color(0xFF5669FF),
                    isSelected: selectedCategoryId == 'workshop',
                    onTap: () => onCategorySelected('workshop'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showLangSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const _LangBottomSheet(),
    );
  }
}

// ── Language picker bottom-sheet ───────────────────────────────────────────

class _LangBottomSheet extends StatelessWidget {
  const _LangBottomSheet();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppLocaleNotifier.instance,
      builder: (_, __) {
        final isAr = AppLocaleNotifier.instance.isArabic;
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select Language', style: AppTextStyles.h2),
              const SizedBox(height: 16),
              _LangTile(
                flag: '🇺🇸',
                label: 'English',
                isSelected: !isAr,
                onTap: () {
                  AppLocaleNotifier.instance.setLocale(const Locale('en'));
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 10),
              _LangTile(
                flag: '🇸🇦',
                label: 'العربية',
                isSelected: isAr,
                onTap: () {
                  AppLocaleNotifier.instance.setLocale(const Locale('ar'));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LangTile extends StatelessWidget {
  const _LangTile({
    required this.flag,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String flag;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderLight,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.body.copyWith(
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textPrimary,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle_rounded,
                  color: AppColors.primary, size: 20),
          ],
        ),
      ),
    );
  }
}
