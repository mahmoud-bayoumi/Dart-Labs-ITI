import 'package:cached_network_image/cached_network_image.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_locale_notifier.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:flutter/material.dart';

class EventHero extends StatelessWidget {
  const EventHero({
    super.key,
    required this.event,
    required this.onBack,
    required this.topPadding,
  });

  final EventModel event;
  final VoidCallback onBack;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Hero image
          event.imageUrl.isNotEmpty
              ? CachedNetworkImage(
                  imageUrl: event.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) =>
                      Container(color: AppColors.backgroundLight),
                  errorWidget: (_, __, ___) =>
                      Container(color: AppColors.backgroundLight),
                )
              : Container(color: AppColors.primary),

          // Dark gradient overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x66000000), Colors.transparent],
              ),
            ),
          ),

          // Back button
          Positioned(
            top: topPadding + 8,
            left: 16,
            child: GestureDetector(
              onTap: onBack,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.85),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    size: 18, color: AppColors.textPrimary),
              ),
            ),
          ),

          // Title
          Positioned(
            top: topPadding + 8,
            left: 64,
            right: 64,
            child: Center(
              child: Text(
                'Event Details',
                style: AppTextStyles.h2.copyWith(color: AppColors.white),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          // Bookmark button — reactive via ListenableBuilder
          Positioned(
            top: topPadding + 8,
            right: 16,
            child: ListenableBuilder(
              listenable: FavoritesService.instance,
              builder: (_, __) {
                final isFav = FavoritesService.instance.isFavorite(event.id);
                return GestureDetector(
                  onTap: () =>
                      FavoritesService.instance.toggle(event.id, event: event),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isFav
                          ? AppColors.primary
                          : AppColors.white.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFav
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 20,
                      color: isFav ? AppColors.white : AppColors.textPrimary,
                    ),
                  ),
                );
              },
            ),
          ),

          // Live badge
          if (event.isLive)
            Positioned(
              bottom: 16,
              left: 16,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF4C60),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'LIVE',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Language toggle icon (globe) — top-right of hero
          Positioned(
            top: topPadding + 56,
            right: 16,
            child: ListenableBuilder(
              listenable: AppLocaleNotifier.instance,
              builder: (_, __) {
                final isAr = AppLocaleNotifier.instance.isArabic;
                return GestureDetector(
                  onTap: () => _showLangSheet(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        isAr ? 'AR' : 'EN',
                        style: AppTextStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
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
