import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/presentation/search/view/views/event_list_tile.dart';
import 'package:eventer_app/presentation/search/view/views/see_all_app_bar.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';
import 'package:eventer_app/widgets/error_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

class SeeAllScreen extends StatefulWidget {
  const SeeAllScreen({super.key, required this.type});
  final String type;

  @override
  State<SeeAllScreen> createState() => _SeeAllScreenState();
}

class _SeeAllScreenState extends State<SeeAllScreen> {
  final _repo = EventRepositoryImpl();
  bool _isLoading = true;
  List<EventModel> _events = [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    try {
      if (widget.type == 'upcoming') {
        _events = await _repo.getUpcomingEvents();
      } else if (widget.type == 'nearby') {
        _events = await _repo.getNearbyEvents();
      } else {
        _events = await _repo.getEvents();
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            SeeAllAppBar(
              title: widget.type == 'upcoming' ? 'Upcoming Events' : 'Events',
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _isLoading
                  ? const LoadingIndicator()
                  : _error != null
                      ? ErrorState(message: _error!, onRetry: () {
                          setState(() => _isLoading = true);
                          _loadEvents();
                        })
                      : ListenableBuilder(
                          listenable: FavoritesService.instance,
                          builder: (context, _) {
                            return ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppDimens.pagePadding, vertical: 8),
                              itemCount: _events.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 1, color: AppColors.borderLight),
                              itemBuilder: (_, i) => EventListTile(
                                event: _events[i],
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.eventDetails,
                                  arguments: _events[i].id,
                                ),
                              ),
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
