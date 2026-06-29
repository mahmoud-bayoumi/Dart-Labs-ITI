import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:flutter/material.dart';

/// App bar for the Notifications screen: back arrow, "Notification" title and
/// a trailing more icon.
class NotificationsAppBar extends StatelessWidget {
  const NotificationsAppBar({
    super.key,
    required this.onBack,
  });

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
          Expanded(
            child: Text(context.l10n.notifications, style: AppTextStyles.h2),
          ),
          const Icon(Icons.more_vert_rounded, color: AppColors.textPrimary),
        ],
      ),
    );
  }
}
