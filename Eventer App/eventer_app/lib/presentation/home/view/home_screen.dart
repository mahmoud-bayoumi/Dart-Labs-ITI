import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/presentation/home/view/views/home_header.dart';
import 'package:eventer_app/presentation/home/view/views/invite_banner.dart';
import 'package:eventer_app/presentation/home/viewmodel/home_viewmodel.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/event_card.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';
import 'package:eventer_app/widgets/section_header.dart';
import 'package:flutter/material.dart';

/// Home screen — Figma-matched layout:
/// - Primary purple app bar with hamburger, location, and bell
/// - White search bar + Filters pill below
/// - Colorful category chips (Sports, Music, Food…)
/// - Upcoming Events horizontal carousel
/// - Invite friends banner
/// - Nearby You vertical list
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = HomeViewModel();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          if (_vm.isLoading) return const LoadingIndicator();
          if (_vm.error != null) {
            return ErrorState(message: _vm.error!, onRetry: _vm.refresh);
          }
          return NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              const SliverToBoxAdapter(child: HomeHeader()),
            ],
            body: RefreshIndicator(
              onRefresh: _vm.refresh,
              color: AppColors.primary,
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // ── Upcoming Events ─────────────────────────────────────
                  SectionHeader(
                    title: 'Upcoming Events',
                    onSeeAll: () =>
                        Navigator.pushNamed(context, AppRoutes.seeAll),
                  ),
                  SizedBox(
                    height: 240,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.pagePadding,
                      ),
                      itemCount: _vm.upcomingEvents.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 16),
                      itemBuilder: (_, i) => EventCard(
                        event: _vm.upcomingEvents[i],
                        variant: EventCardVariant.featured,
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.eventDetails,
                          arguments: _vm.upcomingEvents[i].id,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // ── Invite Friends banner ────────────────────────────────
                  const InviteBanner(),
                  const SizedBox(height: 20),
                  // ── Nearby You list ──────────────────────────────────────
                  SectionHeader(
                    title: 'Nearby You',
                    onSeeAll: () =>
                        Navigator.pushNamed(context, AppRoutes.seeAll),
                  ),
                  ...List.generate(
                    _vm.nearbyEvents.length,
                    (i) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.pagePadding,
                        vertical: 6,
                      ),
                      child: EventCard(
                        event: _vm.nearbyEvents[i],
                        variant: EventCardVariant.horizontal,
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.eventDetails,
                          arguments: _vm.nearbyEvents[i].id,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
