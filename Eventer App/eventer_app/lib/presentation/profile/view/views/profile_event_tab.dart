import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/data/datasources/dummy_data_source.dart';
import 'profile_event_card.dart';

/// Event tab content for the Profile screen — list of organizer's events.
class ProfileEventTab extends StatelessWidget {
  const ProfileEventTab({super.key, this.organizerId});
  final String? organizerId;

  @override
  Widget build(BuildContext context) {
    // Filter events by organizer if provided, else show all
    final events = organizerId != null
        ? DummyDataSource.events
            .where((e) => e.organizerId == organizerId)
            .toList()
        : DummyDataSource.events;

    if (events.isEmpty) {
      return _EmptyEvents();
    }

    return Column(
      children: events
          .map((e) => ProfileEventCard(
                imageUrl: e.imageUrl,
                date: e.date,
                title: e.title,
                venue: '${e.venue} • ${e.location}',
              ))
          .toList(),
    );
  }
}

class _EmptyEvents extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.backgroundLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.event_busy_rounded,
                size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Text(
            'No Events Yet',
            style: AppTextStyles.h2.copyWith(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'This organizer has no upcoming events.',
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
