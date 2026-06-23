import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/presentation/profile/viewmodel/profile_viewmodel.dart';
import 'package:eventer_app/widgets/avatar_widget.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

/// My Profile screen — Figma-matched layout.
/// - Back arrow + "Profile" title
/// - Large centered avatar
/// - Name, Following/Followers stats (divided)
/// - Edit Profile button
/// - About Me section with truncated text
/// - Interest chips
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = ProfileViewModel();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _vm,
          builder: (context, _) {
            if (_vm.isLoading) return const LoadingIndicator();
            if (_vm.error != null) {
              return ErrorState(message: _vm.error!);
            }
            final user = _vm.user!;
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── App bar ───────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              size: 20, color: AppColors.textPrimary),
                        ),
                        const SizedBox(width: 16),
                        Text('Profile', style: AppTextStyles.h2),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // ── Avatar + name ─────────────────────────────────────
                  Center(
                    child: Column(
                      children: [
                        AvatarWidget(imageUrl: user.avatarUrl, size: 96),
                        const SizedBox(height: 12),
                        Text(
                          user.name,
                          style: AppTextStyles.h2.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Stats row: Following | Followers
                        IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _StatColumn(
                                  value: user.followingCount.toString(),
                                  label: 'Following'),
                              VerticalDivider(
                                  color: AppColors.borderLight,
                                  width: 48,
                                  thickness: 1),
                              _StatColumn(
                                  value: user.followerCount.toString(),
                                  label: 'Followers'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Edit Profile button
                        OutlinedButton.icon(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.primary),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppDimens.radiusPill),
                            ),
                            minimumSize: const Size(180, 44),
                            padding:
                                const EdgeInsets.symmetric(horizontal: 24),
                          ),
                          icon: const Icon(Icons.edit_outlined,
                              size: 16, color: AppColors.primary),
                          label: Text(
                            'Edit Profile',
                            style: AppTextStyles.body
                                .copyWith(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // ── About Me ─────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.pagePadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('About Me', style: AppTextStyles.h2),
                        const SizedBox(height: 8),
                        Text(
                          user.bio.isEmpty
                              ? 'Enjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchase.'
                              : user.bio,
                          style: AppTextStyles.body
                              .copyWith(color: AppColors.textSecondary),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            'Read More ↓',
                            style: AppTextStyles.body
                                .copyWith(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // ── Interest section ──────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.pagePadding),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Interest', style: AppTextStyles.h2),
                        GestureDetector(
                          onTap: () {},
                          child: Row(
                            children: [
                              const Icon(Icons.edit_outlined,
                                  size: 14, color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Text('CHANGE',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.pagePadding),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: const [
                        _InterestChip(label: 'Games Online', color: Color(0xFF5669FF)),
                        _InterestChip(label: 'Concert', color: Color(0xFFFF4C60)),
                        _InterestChip(label: 'Music', color: Color(0xFFFF8C42)),
                        _InterestChip(label: 'Art', color: Color(0xFF9747FF)),
                        _InterestChip(label: 'Movie', color: Color(0xFF1DC56B)),
                        _InterestChip(label: 'Others', color: Color(0xFF29B6F6)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.h2.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.bodySmall),
      ],
    );
  }
}

class _InterestChip extends StatelessWidget {
  const _InterestChip({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Text(
        label,
        style: AppTextStyles.body.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}