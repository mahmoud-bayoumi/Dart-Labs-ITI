import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/widgets/avatar_widget.dart';
import 'package:eventer_app/data/models/user_model.dart';

/// Profile header: avatar, name, Following | Followers stat row.
/// Extracted from ProfileScreen for reusability.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Avatar
        AvatarWidget(imageUrl: user.avatarUrl, size: 96),
        const SizedBox(height: 12),
        // Name
        Text(
          user.name,
          style: AppTextStyles.h2.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        // Stats: Following | Followers
        IntrinsicHeight(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              _StatItem(
                value: _formatCount(user.followingCount),
                label: 'Following',
              ),
              Container(
                width: 1,
                height: 32,
                color: AppColors.borderLight,
                margin: const EdgeInsets.symmetric(horizontal: 24),
              ),
              _StatItem(
                value: _formatCount(user.followerCount),
                label: 'Followers',
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatCount(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return n.toString();
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.h2.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTextStyles.bodySmall,
        ),
      ],
    );
  }
}
