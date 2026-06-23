import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/data/models/user_model.dart';
import 'package:eventer_app/widgets/avatar_widget.dart';
import 'package:flutter/material.dart';

/// Organizer row: avatar + name + "Organizer" label + Follow button.
class OrganizerRow extends StatelessWidget {
  const OrganizerRow({super.key, required this.organizer});

  final UserModel organizer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: AppDimens.pagePadding),
      child: Row(
        children: [
          AvatarWidget(imageUrl: organizer.avatarUrl, size: 48),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(organizer.name, style: AppTextStyles.bodyLarge),
              Text('Organizer', style: AppTextStyles.bodySmall),
            ],
          ),
          const Spacer(),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimens.radiusPill),
              ),
              minimumSize: const Size(80, 36),
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            child: Text('Follow',
                style:
                    AppTextStyles.body.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}
