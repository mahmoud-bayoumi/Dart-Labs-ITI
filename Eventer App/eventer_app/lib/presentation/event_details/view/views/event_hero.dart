import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:flutter/material.dart';

/// Full-bleed hero image with a gradient overlay, back button, centered
/// "Event Details" title and a bookmark toggle in the top corners.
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
          event.imageUrl.isNotEmpty
              ? Image.network(event.imageUrl, fit: BoxFit.cover)
              : Container(color: AppColors.primary),
          // Gradient overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x44000000),
                  Colors.transparent,
                ],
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
          // Title overlay
          Positioned(
            top: topPadding + 8,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Event Details',
                style: AppTextStyles.h2.copyWith(color: AppColors.white),
              ),
            ),
          ),
          // Bookmark
          Positioned(
            top: topPadding + 8,
            right: 16,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.85),
                shape: BoxShape.circle,
              ),
              child: Icon(
                event.isFavourite
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                size: 20,
                color: event.isFavourite
                    ? AppColors.primary
                    : AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
