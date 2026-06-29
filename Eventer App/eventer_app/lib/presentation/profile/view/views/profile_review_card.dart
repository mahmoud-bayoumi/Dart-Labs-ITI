import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';

/// Single review card for the Profile → REVIEWS tab.
/// Shows avatar, reviewer name, date, star rating, and review text.
class ProfileReviewCard extends StatelessWidget {
  const ProfileReviewCard({
    super.key,
    required this.name,
    required this.date,
    required this.avatarUrl,
    required this.rating,
    required this.review,
  });

  final String name;
  final String date;
  final String avatarUrl;
  final int rating;
  final String review;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.backgroundLight,
            backgroundImage: NetworkImage(avatarUrl),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + Date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      date,
                      style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Stars
                Row(
                  children: List.generate(5, (i) {
                    return Icon(
                      i < rating ? Icons.star_rounded : Icons.star_outline_rounded,
                      size: 15,
                      color: i < rating
                          ? const Color(0xFFFFCC6C) // accentAmber
                          : AppColors.borderLight,
                    );
                  }),
                ),
                const SizedBox(height: 10),
                // Review text
                Text(
                  review,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.55,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
