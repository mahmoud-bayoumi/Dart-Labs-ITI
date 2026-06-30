import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/presentation/profile/cubit/profile_cubit.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_about_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_action_buttons.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_event_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_header.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_reviews_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_saved_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_tab_bar.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Fully stateless — all state (user, tickets, active tab) lives in [ProfileCubit].
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  Future<void> _signOut(BuildContext context) async {
    final storage = StorageService.instance;
    await storage.setLoggedIn(false);
    await storage.clearRememberedCredentials();
    if (context.mounted) {
      Navigator.pushNamedAndRemoveUntil(
          context, AppRoutes.splash, (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) return const LoadingIndicator();
            if (state is ProfileFailure) {
              return ErrorState(message: state.message);
            }

            final loaded = state as ProfileLoaded;
            final user = loaded.user;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ── App bar ───────────────────────────────────────────
                  _ProfileAppBar(isOwnProfile: true),

                  const SizedBox(height: 20),

                  // ── Avatar + stats ────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: ProfileHeader(user: user),
                  ),

                  const SizedBox(height: 20),

                  // ── Edit / Sign-out buttons ───────────────────────────
                  ProfileActionButtons(
                    mode: ProfileButtonMode.ownProfile,
                    onEdit: () {},
                    onSignOut: () => _signOut(context),
                  ),

                  const SizedBox(height: 28),

                  // ── Tab bar ───────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        ProfileTabBar(
                          selectedIndex: loaded.tabIndex,
                          onTabChanged: context.read<ProfileCubit>().selectTab,
                          tabs: [
                            context.l10n.aboutTab,
                            context.l10n.eventTab,
                            context.l10n.reviewsTab,
                            'SAVED',
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Divider(color: AppColors.borderLight, height: 1),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Tab content ───────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _tabContent(loaded),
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

  Widget _tabContent(ProfileLoaded state) {
    switch (state.tabIndex) {
      case 0:
        return ProfileAboutTab(
          bio: state.user.bio,
          interests: kDefaultInterests,
        );
      case 1:
        return ProfileEventTab(organizerId: state.user.id);
      case 2:
        return const ProfileReviewsTab();
      case 3:
        return const ProfileSavedTab();
      default:
        return const SizedBox.shrink();
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// App bar (stateless)
// ─────────────────────────────────────────────────────────────────────────────
class _ProfileAppBar extends StatelessWidget {
  const _ProfileAppBar({required this.isOwnProfile});
  final bool isOwnProfile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () =>
                Navigator.canPop(context) ? Navigator.pop(context) : null,
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: AppColors.textPrimary,
            ),
          ),
          if (isOwnProfile)
            Text(context.l10n.profile, style: AppTextStyles.h2)
          else
            const SizedBox.shrink(),
          isOwnProfile
              ? const SizedBox(width: 20)
              : GestureDetector(
                  onTap: () {},
                  child: const Icon(
                    Icons.more_vert_rounded,
                    size: 22,
                    color: AppColors.textPrimary,
                  ),
                ),
        ],
      ),
    );
  }
}
