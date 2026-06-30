import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/presentation/home/cubit/home_cubit.dart';
import 'package:eventer_app/presentation/home/view/views/home_header.dart';
import 'package:eventer_app/presentation/home/view/views/invite_banner.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/event_card.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';
import 'package:eventer_app/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: const _HomeBody(),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: ListenableBuilder(
        listenable: FavoritesService.instance,
        builder: (context, _) {
          return BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading) return const LoadingIndicator();
              if (state is HomeFailure) {
                return ErrorState(
                  message: state.message,
                  onRetry: () => context.read<HomeCubit>().refresh(),
                );
              }
              final loaded = state as HomeLoaded;
              return NestedScrollView(
                headerSliverBuilder: (_, __) => [
                  SliverToBoxAdapter(
                    child: HomeHeader(
                      selectedCategoryId: loaded.selectedCategoryId,
                      onCategorySelected:
                          context.read<HomeCubit>().selectCategory,
                    ),
                  ),
                ],
                body: RefreshIndicator(
                  onRefresh: () => context.read<HomeCubit>().refresh(),
                  color: AppColors.primary,
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      SectionHeader(
                        title: context.l10n.upcomingEvents,
                        onSeeAll: () => Navigator.pushNamed(
                            context, AppRoutes.seeAll,
                            arguments: 'upcoming'),
                      ),
                      SizedBox(
                        height: 240,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppDimens.pagePadding),
                          itemCount: loaded.upcomingEvents.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 16),
                          itemBuilder: (_, i) => EventCard(
                            event: loaded.upcomingEvents[i],
                            variant: EventCardVariant.featured,
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.eventDetails,
                              arguments: loaded.upcomingEvents[i].id,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const InviteBanner(),
                      const SizedBox(height: 20),
                      SectionHeader(
                        title: context.l10n.nearbyYou,
                        onSeeAll: () => Navigator.pushNamed(
                            context, AppRoutes.seeAll,
                            arguments: 'nearby'),
                      ),
                      ...List.generate(
                        loaded.nearbyEvents.length,
                        (i) => Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimens.pagePadding,
                            vertical: 6,
                          ),
                          child: EventCard(
                            event: loaded.nearbyEvents[i],
                            variant: EventCardVariant.horizontal,
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.eventDetails,
                              arguments: loaded.nearbyEvents[i].id,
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
          );
        },
      ),
    );
  }
}
