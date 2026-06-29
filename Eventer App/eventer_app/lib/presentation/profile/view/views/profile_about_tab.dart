import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';

/// "About Me" + "Interest" tab content for the Profile screen.
/// Matches Figma: bio text with Read More, Interest chips with CHANGE button.
class ProfileAboutTab extends StatefulWidget {
  const ProfileAboutTab({
    super.key,
    required this.bio,
    required this.interests,
  });

  final String bio;
  final List<InterestData> interests;

  @override
  State<ProfileAboutTab> createState() => _ProfileAboutTabState();
}

class _ProfileAboutTabState extends State<ProfileAboutTab> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final text = widget.bio.isEmpty
        ? 'Enjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchase.'
        : widget.bio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── About Me ────────────────────────────────────────────────────
        Text(context.l10n.aboutMe, style: AppTextStyles.h2),
        const SizedBox(height: 10),
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 250),
          crossFadeState: _expanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: Text(
            text,
            style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary, height: 1.6),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          secondChild: Text(
            text,
            style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary, height: 1.6),
          ),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Text(
            _expanded ? '${context.l10n.readLess} ↑' : '${context.l10n.readMore} ↓',
            style: AppTextStyles.body.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 24),
        // ── Interest ────────────────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.l10n.interest, style: AppTextStyles.h2),
            GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  const Icon(Icons.edit_outlined,
                      size: 13, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(
                    context.l10n.change,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: widget.interests.map((i) => _InterestChip(data: i)).toList(),
        ),
      ],
    );
  }
}

// ── Interest data ────────────────────────────────────────────────────

/// Public model for an interest chip (label + background color).
class InterestData {
  const InterestData({required this.label, required this.color});
  final String label;
  final Color color;
}

/// Default interests matching Figma profile design.
const kDefaultInterests = [
  InterestData(label: 'Games Online', color: Color(0xFF5669FF)),
  InterestData(label: 'Concert', color: Color(0xFFFF4C60)),
  InterestData(label: 'Music', color: Color(0xFFFF8C42)),
  InterestData(label: 'Art', color: Color(0xFF9747FF)),
  InterestData(label: 'Movie', color: Color(0xFF1DC56B)),
  InterestData(label: 'Others', color: Color(0xFF29B6F6)),
];

class _InterestChip extends StatelessWidget {
  const _InterestChip({required this.data});
  final InterestData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        color: data.color,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Text(
        data.label,
        style: AppTextStyles.body.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}
