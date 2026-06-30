import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/presentation/event_details/cubit/event_details_cubit.dart';
import 'package:eventer_app/presentation/event_details/view/views/attendee_card.dart';
import 'package:eventer_app/presentation/event_details/view/views/buy_ticket_bar.dart';
import 'package:eventer_app/presentation/event_details/view/views/event_hero.dart';
import 'package:eventer_app/presentation/event_details/view/views/info_row.dart';
import 'package:eventer_app/presentation/event_details/view/views/organizer_row.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key, required this.eventId});
  final String eventId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EventDetailsCubit(eventId),
      child: const _EventDetailsBody(),
    );
  }
}

class _EventDetailsBody extends StatelessWidget {
  const _EventDetailsBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: ListenableBuilder(
        listenable: FavoritesService.instance,
        builder: (context, _) {
          return BlocBuilder<EventDetailsCubit, EventDetailsState>(
            builder: (context, state) {
              if (state is EventDetailsLoading) return const LoadingIndicator();
              if (state is EventDetailsFailure) {
                return ErrorState(message: state.message);
              }
              final loaded = state as EventDetailsLoaded;
              final event = loaded.event;
              final topPadding = MediaQuery.of(context).padding.top;
              return Stack(
                children: [
                  CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: EventHero(
                          event: event,
                          onBack: () => Navigator.pop(context),
                          topPadding: topPadding,
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AttendeeCard(),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppDimens.pagePadding),
                              child: Text(
                                event.title,
                                style: AppTextStyles.h1.copyWith(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            InfoRow(
                              icon: Icons.calendar_month_outlined,
                              iconColor: AppColors.primary,
                              iconBg: const Color(0xFFEEEFFF),
                              title: event.date,
                              subtitle: event.time.isNotEmpty
                                  ? event.time
                                  : 'Tuesday, 4:00PM – 9:00PM',
                            ),
                            const SizedBox(height: 16),
                            InfoRow(
                              icon: Icons.location_on_outlined,
                              iconColor: AppColors.primary,
                              iconBg: const Color(0xFFEEEFFF),
                              title: event.venue,
                              subtitle: event.location,
                            ),
                            const SizedBox(height: 20),
                            if (loaded.organizer != null)
                              OrganizerRow(organizer: loaded.organizer!),
                            const SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppDimens.pagePadding),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(context.l10n.about,
                                      style: AppTextStyles.h2),
                                  const SizedBox(height: 8),
                                  Text(
                                    event.about,
                                    style: AppTextStyles.body.copyWith(
                                        color: AppColors.textSecondary),
                                    maxLines: 4,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: BuyTicketBar(
                      price: event.price,
                      bottomPadding: MediaQuery.of(context).padding.bottom,
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
