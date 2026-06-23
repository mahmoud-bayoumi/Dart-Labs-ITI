import 'package:cached_network_image/cached_network_image.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Invite Friends banner shown between the Upcoming and Nearby sections.
class InviteBanner extends StatelessWidget {
  const InviteBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppDimens.pagePadding),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0FF),
        borderRadius: BorderRadius.circular(AppDimens.radiusCard),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Invite your friends',
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text('Get \$20 for ticket', style: AppTextStyles.bodySmall),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                  ),
                  child: Text(
                    'INVITE',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Gift illustration
          CachedNetworkImage(
            imageUrl:
                'https://images.unsplash.com/photo-1513151233558-d860c5398176?w=200',
            width: 100,
            height: 100,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(
              width: 100,
              height: 100,
              color: AppColors.backgroundLight,
            ),
            errorWidget: (_, __, ___) => Container(
              width: 100,
              height: 100,
              color: AppColors.backgroundLight,
              child: const Icon(
                Icons.card_giftcard_rounded,
                size: 40,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
