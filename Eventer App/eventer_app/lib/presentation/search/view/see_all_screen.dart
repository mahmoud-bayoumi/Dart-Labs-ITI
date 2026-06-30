import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/presentation/search/cubit/see_all_cubit.dart';
import 'package:eventer_app/presentation/search/view/views/event_list_tile.dart';
import 'package:eventer_app/presentation/search/view/views/see_all_app_bar.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

class SeeAllScreen extends StatelessWidget {
  const SeeAllScreen({super.key, required this.type});
  final String type;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SeeAllCubit(type),
      child: _SeeAllBody(type: type),
    );
  }
}

class _SeeAllBody extends StatelessWidget {
  const _SeeAllBody({required this.type});
  final String type;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            SeeAllAppBar(
              title: type == 'upcoming' ? 'Upcoming Events' : 'Events',
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListenableBuilder(
                listenable: FavoritesService.instance,
                builder: (context, _) {
                  return BlocBuilder<SeeAllCubit, SeeAllState>(
                    builder: (context, state) {
                      if (state is SeeAllLoading) return const LoadingIndicator();
                      if (state is SeeAllFailure) {
                        return ErrorState(
                          message: state.message,
                          onRetry: () => context.read<SeeAllCubit>().refresh(),
                        );
                      }
                      final events = (state as SeeAllLoaded).events;
                      return ListView.separated(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppDimens.pagePadding, vertical: 8),
                        itemCount: events.length,
                        separatorBuilder: (_, __) => const Divider(
                            height: 1, color: AppColors.borderLight),
                        itemBuilder: (_, i) => EventListTile(
                          event: events[i],
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.eventDetails,
                            arguments: events[i].id,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
