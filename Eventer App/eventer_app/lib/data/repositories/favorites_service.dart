import 'package:flutter/material.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/data/datasources/dummy_data_source.dart';
import 'package:eventer_app/data/models/event_model.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();
  static final FavoritesService instance = FavoritesService._();

  Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  Future<void> init() async {
    _favoriteIds = await StorageService.instance.getFavoriteIds();
    notifyListeners();
  }

  bool isFavorite(String eventId) => _favoriteIds.contains(eventId);

  /// Toggle favourite state for [eventId].
  /// Pass [event] when the event comes from the API so the full data is cached;
  /// dummy events are already available from [DummyDataSource].
  Future<void> toggle(String eventId, {EventModel? event}) async {
    final isCurrentlyFav = _favoriteIds.contains(eventId);
    await StorageService.instance.toggleFavorite(eventId);

    if (isCurrentlyFav) {
      // Removing: only delete cached JSON for API events (keep dummy accessible)
      final isDummy = DummyDataSource.events.any((e) => e.id == eventId);
      if (!isDummy) {
        await StorageService.instance.removeEventJson(eventId);
      }
    } else {
      // Adding: persist JSON if event is provided and not a dummy
      if (event != null) {
        final isDummy = DummyDataSource.events.any((e) => e.id == eventId);
        if (!isDummy) {
          await StorageService.instance.saveEventJson(eventId, event.toJson());
        }
      }
    }

    _favoriteIds = await StorageService.instance.getFavoriteIds();
    notifyListeners();
  }

  Future<void> add(String eventId, {EventModel? event}) async {
    await StorageService.instance.addFavorite(eventId);
    if (event != null) {
      final isDummy = DummyDataSource.events.any((e) => e.id == eventId);
      if (!isDummy) {
        await StorageService.instance.saveEventJson(eventId, event.toJson());
      }
    }
    _favoriteIds = await StorageService.instance.getFavoriteIds();
    notifyListeners();
  }

  Future<void> remove(String eventId) async {
    await StorageService.instance.removeFavorite(eventId);
    final isDummy = DummyDataSource.events.any((e) => e.id == eventId);
    if (!isDummy) {
      await StorageService.instance.removeEventJson(eventId);
    }
    _favoriteIds = await StorageService.instance.getFavoriteIds();
    notifyListeners();
  }

  /// Returns the full [EventModel] list for all currently saved event IDs.
  /// Merges dummy events (looked up by ID) with API events (reconstructed
  /// from the cached JSON written when the user first favourited them).
  Future<List<EventModel>> getSavedEvents() async {
    final ids = _favoriteIds;
    if (ids.isEmpty) return const [];

    final result = <EventModel>[];

    for (final id in ids) {
      // 1. Check dummy data first (always available, no JSON needed)
      final dummy = DummyDataSource.events.cast<EventModel?>().firstWhere(
            (e) => e?.id == id,
            orElse: () => null,
          );
      if (dummy != null) {
        result.add(dummy);
        continue;
      }

      // 2. Try cached JSON for API-sourced events
      final json = await StorageService.instance.getEventJson(id);
      if (json != null) {
        result.add(EventModel.fromStoredJson(json));
      }
    }

    return result;
  }
}
