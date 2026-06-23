import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/presentation/home/view/views/category_pill.dart';
import 'package:flutter/material.dart';

/// Home screen header: purple app bar with location + bell, the search and
/// Filters pills, and the horizontally scrollable category chips.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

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
                  const SizedBox(width: 12),
                  // Filters pill
                  GestureDetector(
                    onTap: () {},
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
                children: const [
                  CategoryPill(
                    label: 'Sports',
                    icon: Icons.sports_basketball_outlined,
                    color: Color(0xFFFF4C60),
                  ),
                  SizedBox(width: 12),
                  CategoryPill(
                    label: 'Music',
                    icon: Icons.music_note_rounded,
                    color: Color(0xFFFF8C42),
                  ),
                  SizedBox(width: 12),
                  CategoryPill(
                    label: 'Food',
                    icon: Icons.restaurant_menu_rounded,
                    color: Color(0xFF1DC56B),
                  ),
                  SizedBox(width: 12),
                  CategoryPill(
                    label: 'Art',
                    icon: Icons.palette_outlined,
                    color: Color(0xFF9747FF),
                  ),
                  SizedBox(width: 12),
                  CategoryPill(
                    label: 'Tech',
                    icon: Icons.computer_outlined,
                    color: Color(0xFF5669FF),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
