import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

/// App bar for the "Events / See All" screen: back arrow, title, search and
/// more icons on the trailing side.
class SeeAllAppBar extends StatelessWidget {
  const SeeAllAppBar({
    super.key,
    required this.title,
    required this.onBack,
  });

  final String title;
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
          Expanded(child: Text(title, style: AppTextStyles.h2)),
          const Icon(Icons.search_rounded,
              size: 22, color: AppColors.textPrimary),
          const SizedBox(width: 16),
          const Icon(Icons.more_vert_rounded,
              size: 22, color: AppColors.textPrimary),
        ],
      ),
    );
  }
}
