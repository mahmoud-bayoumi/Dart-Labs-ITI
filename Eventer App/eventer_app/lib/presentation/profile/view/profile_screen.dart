import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_about_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_action_buttons.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_event_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_header.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_reviews_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_saved_tab.dart';
import 'package:eventer_app/presentation/profile/view/views/profile_tab_bar.dart';
import 'package:eventer_app/presentation/profile/viewmodel/profile_viewmodel.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileViewModel _vm;
  int _tabIndex = 0;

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

  Future<void> _signOut() async {
    final storage = StorageService.instance;
    await storage.setLoggedIn(false);
    await storage.clearRememberedCredentials();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(
          context, AppRoutes.splash, (route) => false);
    }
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _ProfileAppBar(isOwnProfile: true),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: ProfileHeader(user: user),
                  ),
                  const SizedBox(height: 20),
                  ProfileActionButtons(
                    mode: ProfileButtonMode.ownProfile,
                    onEdit: () {},
                    onSignOut: _signOut,
                  ),
                  const SizedBox(height: 28),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        ProfileTabBar(
                          selectedIndex: _tabIndex,
                          onTabChanged: (i) => setState(() => _tabIndex = i),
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _buildTabContent(user),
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

  Widget _buildTabContent(dynamic user) {
    switch (_tabIndex) {
      case 0:
        return ProfileAboutTab(
          bio: user.bio as String,
          interests: kDefaultInterests,
        );
      case 1:
        return ProfileEventTab(organizerId: user.id as String);
      case 2:
        return const ProfileReviewsTab();
      case 3:
        return const ProfileSavedTab();
      default:
        return const SizedBox.shrink();
    }
  }
}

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
