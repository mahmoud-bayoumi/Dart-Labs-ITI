import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/data/datasources/dummy_data_source.dart';
import 'package:eventer_app/presentation/search/view/views/event_list_tile.dart';
import 'package:eventer_app/presentation/search/view/views/see_all_app_bar.dart';

/// See All Events screen — matches Figma "Events" screen.
/// Shows full list of events with square thumbnails, date, title, venue.
class SeeAllScreen extends StatelessWidget {
  const SeeAllScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = DummyDataSource.events;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── App bar ─────────────────────────────────────────────────
            SeeAllAppBar(
              title: 'Events',
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 8),
            // ── Events list ──────────────────────────────────────────────
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.pagePadding, vertical: 8),
                itemCount: events.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, color: AppColors.borderLight),
                itemBuilder: (_, i) => EventListTile(
                  event: events[i],
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.eventDetails,
                    arguments: events[i].id,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
