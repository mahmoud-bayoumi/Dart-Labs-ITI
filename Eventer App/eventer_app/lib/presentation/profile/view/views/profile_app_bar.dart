import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

/// App bar for the Profile screen: back arrow + "Profile" title.
class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBack,
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                size: 20, color: AppColors.textPrimary),
          ),
          const SizedBox(width: 16),
          Text('Profile', style: AppTextStyles.h2),
        ],
      ),
    );
  }
}
