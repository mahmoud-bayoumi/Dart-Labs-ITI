import 'package:eventer_app/data/models/category_model.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';
import 'package:flutter/material.dart';

/// ViewModel for the Home screen. Loads categories and events from the
/// repository and exposes them to the view.
///
/// * Upcoming Events  — fetched from the API sorted by date (asc).
/// * Nearby / filtered — fetched by [_selectedCategoryId]; defaults to
///   'sport' (the first category pill) so the home screen is never blank.
class HomeViewModel extends ChangeNotifier {
  HomeViewModel() {
    _load();
  }

  final _repo = EventRepositoryImpl();

  bool _isLoading = true;
  List<EventModel> _upcomingEvents = [];
  List<EventModel> _nearbyEvents = [];
  List<CategoryModel> _categories = [];

  /// First category pill ('sport') is pre-selected on launch.
  String _selectedCategoryId = 'sport';
  String? _error;

  bool get isLoading => _isLoading;
  List<EventModel> get upcomingEvents => _upcomingEvents;
  List<EventModel> get nearbyEvents => _nearbyEvents;
  List<CategoryModel> get categories => _categories;
  String get selectedCategoryId => _selectedCategoryId;
  String? get error => _error;

  Future<void> _load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      // Fetch both sections in parallel for faster load.
      final results = await Future.wait([
        _repo.getUpcomingEvents(),
        _repo.getEventsByCategory(_selectedCategoryId),
        _repo.getCategories(),
      ]);
      _upcomingEvents = results[0] as List<EventModel>;
      _nearbyEvents   = results[1] as List<EventModel>;
      _categories     = results[2] as List<CategoryModel>;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Called when the user taps a category pill.
  /// Updates the selection immediately (for UI feedback), then fetches.
  Future<void> selectCategory(String id) async {
    _selectedCategoryId = id;
    notifyListeners();
    try {
      _nearbyEvents = await _repo.getEventsByCategory(id);
    } catch (_) {}
    notifyListeners();
  }

  Future<void> refresh() => _load();
}
