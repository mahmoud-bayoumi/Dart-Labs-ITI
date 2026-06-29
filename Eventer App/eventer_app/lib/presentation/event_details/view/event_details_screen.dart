import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/presentation/event_details/view/views/attendee_card.dart';
import 'package:eventer_app/presentation/event_details/view/views/buy_ticket_bar.dart';
import 'package:eventer_app/presentation/event_details/view/views/event_hero.dart';
import 'package:eventer_app/presentation/event_details/view/views/info_row.dart';
import 'package:eventer_app/presentation/event_details/view/views/organizer_row.dart';
import 'package:eventer_app/presentation/event_details/viewmodel/event_details_viewmodel.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key, required this.eventId});
  final String eventId;

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late final EventDetailsViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = EventDetailsViewModel(widget.eventId);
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
      body: ListenableBuilder(
        listenable: Listenable.merge([_vm, FavoritesService.instance]),
        builder: (context, _) {
          if (_vm.isLoading) return const LoadingIndicator();
          if (_vm.error != null) {
            return ErrorState(message: _vm.error!);
          }
          final event = _vm.event!;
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
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 0),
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
                                subtitle: 'Tuesday, 4:00PM – 9:00PM',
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
                              if (_vm.organizer != null)
                                OrganizerRow(organizer: _vm.organizer!),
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
      ),
    );
  }
}
