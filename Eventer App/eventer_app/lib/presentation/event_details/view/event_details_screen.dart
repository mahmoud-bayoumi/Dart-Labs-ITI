import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/presentation/event_details/view/views/attendee_card.dart';
import 'package:eventer_app/presentation/event_details/view/views/buy_ticket_bar.dart';
import 'package:eventer_app/presentation/event_details/view/views/event_hero.dart';
import 'package:eventer_app/presentation/event_details/view/views/info_row.dart';
import 'package:eventer_app/presentation/event_details/view/views/organizer_row.dart';
import 'package:eventer_app/presentation/event_details/viewmodel/event_details_viewmodel.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

/// Event Details screen — Figma-matched layout.
/// - Full-bleed hero image with back arrow + bookmark overlay
/// - Floating white card with attendee avatars + Invite button
/// - Title (large, bold)
/// - Info rows: date/time, venue (with colored icon boxes)
/// - Organizer row with Follow button
/// - About Event section
/// - BUY TICKET button with price + arrow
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
        listenable: _vm,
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
                  // ── Hero image ──────────────────────────────────────────
                  SliverToBoxAdapter(
                    child: EventHero(
                      event: event,
                      onBack: () => Navigator.pop(context),
                      topPadding: topPadding,
                    ),
                  ),
                  // ── Content ─────────────────────────────────────────────
                  SliverToBoxAdapter(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Attendee + Invite row
                              const AttendeeCard(),
                              // Event title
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
                              // Date/time info row
                              InfoRow(
                                icon: Icons.calendar_month_outlined,
                                iconColor: AppColors.primary,
                                iconBg: const Color(0xFFEEEFFF),
                                title: event.date,
                                subtitle: 'Tuesday, 4:00PM – 9:00PM',
                              ),
                              const SizedBox(height: 16),
                              // Venue info row
                              InfoRow(
                                icon: Icons.location_on_outlined,
                                iconColor: AppColors.primary,
                                iconBg: const Color(0xFFEEEFFF),
                                title: event.venue,
                                subtitle: event.location,
                              ),
                              const SizedBox(height: 20),
                              // Organizer
                              if (_vm.organizer != null)
                                OrganizerRow(organizer: _vm.organizer!),
                              const SizedBox(height: 20),
                              // About Event
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: AppDimens.pagePadding),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('About Event',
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
              // ── Bottom "Buy Ticket" button ──────────────────────────────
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
