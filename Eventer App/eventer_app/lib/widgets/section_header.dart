import 'package:flutter/material.dart';

import '../core/constants/app_text_styles.dart';

/// "Title + See All" row used across Home and listing screens.
/// [title] is the section heading. [onSeeAll] is the optional
/// callback for the "See All" link. Omit [onSeeAll] to hide the link.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
    this.seeAllLabel = 'See All',
  });

  final String title;
  final VoidCallback? onSeeAll;
  final String seeAllLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: AppTextStyles.h2),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Row(
                children: [
                  Text(seeAllLabel, style: AppTextStyles.labelSeeAll),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 16,
                    color: Color(0xFF747688),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
