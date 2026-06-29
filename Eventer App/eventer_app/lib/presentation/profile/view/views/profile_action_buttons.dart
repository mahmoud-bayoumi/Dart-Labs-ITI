import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';

enum ProfileButtonMode { ownProfile, otherProfile }

class ProfileActionButtons extends StatelessWidget {
  const ProfileActionButtons({
    super.key,
    this.mode = ProfileButtonMode.ownProfile,
    this.onEdit,
    this.onSignOut,
    this.onFollow,
    this.onMessage,
    this.isFollowing = false,
  });

  final ProfileButtonMode mode;
  final VoidCallback? onEdit;
  final VoidCallback? onSignOut;
  final VoidCallback? onFollow;
  final VoidCallback? onMessage;
  final bool isFollowing;

  @override
  Widget build(BuildContext context) {
    if (mode == ProfileButtonMode.ownProfile) {
      return Column(
        children: [
          _EditProfileButton(onTap: onEdit),
          const SizedBox(height: 12),
          _SignOutButton(onTap: onSignOut),
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _FollowButton(isFollowing: isFollowing, onTap: onFollow),
        const SizedBox(width: 16),
        _MessageButton(onTap: onMessage),
      ],
    );
  }
}

class _EditProfileButton extends StatelessWidget {
  const _EditProfileButton({this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppColors.primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusPill),
        ),
        minimumSize: const Size(180, 46),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        foregroundColor: AppColors.primary,
      ),
      icon: const Icon(Icons.edit_outlined, size: 18),
      label: Text(
        context.l10n.editProfile,
        style: AppTextStyles.body.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SignOutButton extends StatelessWidget {
  const _SignOutButton({this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppColors.error),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusPill),
        ),
        minimumSize: const Size(180, 46),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        foregroundColor: AppColors.error,
      ),
      icon: const Icon(Icons.logout_rounded, size: 18),
      label: Text(
        'Sign Out',
        style: AppTextStyles.body.copyWith(
          color: AppColors.error,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _FollowButton extends StatelessWidget {
  const _FollowButton({required this.isFollowing, this.onTap});
  final bool isFollowing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isFollowing ? AppColors.backgroundLight : AppColors.primary,
        foregroundColor:
            isFollowing ? AppColors.primary : AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusPill),
          side: isFollowing
              ? const BorderSide(color: AppColors.primary)
              : BorderSide.none,
        ),
        minimumSize: const Size(130, 46),
      ),
      icon: Icon(
        isFollowing
            ? Icons.check_circle_outline_rounded
            : Icons.person_add_alt_1_outlined,
        size: 18,
      ),
      label: Text(
        isFollowing ? context.l10n.following : context.l10n.follow,
        style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _MessageButton extends StatelessWidget {
  const _MessageButton({this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppColors.primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusPill),
        ),
        minimumSize: const Size(130, 46),
        foregroundColor: AppColors.primary,
      ),
      icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
      label: Text(
        context.l10n.message,
        style: AppTextStyles.body.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
