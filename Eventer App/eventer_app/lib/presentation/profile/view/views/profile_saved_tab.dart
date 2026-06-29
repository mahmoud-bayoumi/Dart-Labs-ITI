import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/widgets/event_card.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

class ProfileSavedTab extends StatefulWidget {
  const ProfileSavedTab({super.key});

  @override
  State<ProfileSavedTab> createState() => _ProfileSavedTabState();
}

class _ProfileSavedTabState extends State<ProfileSavedTab> {
  List<EventModel> _savedEvents = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    FavoritesService.instance.addListener(_onFavoritesChanged);
    _loadSavedEvents();
  }

  @override
  void dispose() {
    FavoritesService.instance.removeListener(_onFavoritesChanged);
    super.dispose();
  }

  void _onFavoritesChanged() => _loadSavedEvents();

  Future<void> _loadSavedEvents() async {
    final events = await FavoritesService.instance.getSavedEvents();
    if (!mounted) return;
    setState(() {
      _savedEvents = events;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: LoadingIndicator(),
      );
    }

    if (_savedEvents.isEmpty) {
      return const _EmptySaved();
    }

    return Column(
      children: _savedEvents
          .map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: EventCard(
                event: e,
                variant: EventCardVariant.horizontal,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.eventDetails,
                  arguments: e.id,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _EmptySaved extends StatelessWidget {
  const _EmptySaved();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: AppColors.backgroundLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.bookmark_border_rounded,
                size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Text(
            'No Saved Events',
            style: AppTextStyles.h2.copyWith(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the bookmark icon on any event\nto save it here.',
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
