import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Floating white card showing the avatar stack, the "+20 Going" count and
/// an Invite button.
class AttendeeCard extends StatelessWidget {
  const AttendeeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: AppDimens.pagePadding, vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimens.radiusCard),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadowBase.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar stack
          SizedBox(
            width: 80,
            height: 36,
            child: Stack(
              children: [
                _buildAvatar('https://i.pravatar.cc/150?img=1', 0),
                _buildAvatar('https://i.pravatar.cc/150?img=2', 24),
                _buildAvatar('https://i.pravatar.cc/150?img=3', 48),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '+20 Going',
            style: AppTextStyles.body.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimens.radiusPill),
              ),
              minimumSize: const Size(80, 36),
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            child: Text('Invite',
                style: AppTextStyles.body.copyWith(color: AppColors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String url, double left) {
    return Positioned(
      left: left,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.white, width: 2),
        ),
        child: CircleAvatar(
          radius: 16,
          backgroundImage: NetworkImage(url),
        ),
      ),
    );
  }
}
