import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Horizontal divider with an "OR" label in the middle, used to separate
/// the primary sign-in button from the social login buttons.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.borderLight)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('OR', style: AppTextStyles.labelOr),
        ),
        const Expanded(child: Divider(color: AppColors.borderLight)),
      ],
    );
  }
}
