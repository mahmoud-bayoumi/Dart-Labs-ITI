import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_text_styles.dart';

/// Custom bottom navigation bar matching the EventHub Figma design.
/// - 4 tabs: Explore, Events, Map, Profile
/// - Floating purple "+" button in the center
/// [currentIndex] tracks the active tab. [onTap] fires with new index.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // ── Nav container ─────────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 68,
              decoration: const BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1A505588),
                    blurRadius: 20,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Explore
                  Expanded(child: _NavTab(
                    icon: Icons.explore_rounded,
                    label: 'Explore',
                    isActive: currentIndex == 0,
                    onTap: () => onTap(0),
                  )),
                  // Events
                  Expanded(child: _NavTab(
                    icon: Icons.calendar_today_outlined,
                    label: 'Events',
                    isActive: currentIndex == 1,
                    onTap: () => onTap(1),
                  )),
                  // Center gap for + button
                  const SizedBox(width: 56),
                  // Map
                  Expanded(child: _NavTab(
                    icon: Icons.location_on_outlined,
                    label: 'Map',
                    isActive: currentIndex == 2,
                    onTap: () => onTap(2),
                  )),
                  // Profile
                  Expanded(child: _NavTab(
                    icon: Icons.person_outline_rounded,
                    label: 'Profile',
                    isActive: currentIndex == 3,
                    onTap: () => onTap(3),
                  )),
                ],
              ),
            ),
          ),
          // ── Floating "+" center button ─────────────────────────────────
          Positioned(
            bottom: 20,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x445669FF),
                      blurRadius: 16,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.add_rounded,
                    color: AppColors.white, size: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  const _NavTab({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          Icon(
            icon,
            size: 24,
            color: isActive ? AppColors.primary : AppColors.iconGray,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 10,
              color: isActive ? AppColors.primary : AppColors.iconGray,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
