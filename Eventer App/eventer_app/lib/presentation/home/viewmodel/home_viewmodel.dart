import 'package:flutter/material.dart';
import 'package:eventer_app/data/models/category_model.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';

/// ViewModel for the Home screen. Loads categories and events from the
/// repository and exposes them to the view.
class HomeViewModel extends ChangeNotifier {
  HomeViewModel() {
    _load();
  }

  final _repo = const EventRepositoryImpl();

  bool _isLoading = true;
  List<EventModel> _upcomingEvents = [];
  List<EventModel> _nearbyEvents = [];
  List<CategoryModel> _categories = [];
  String _selectedCategoryId = 'all';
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
      _upcomingEvents = await _repo.getUpcomingEvents();
      _nearbyEvents = await _repo.getNearbyEvents();
      _categories = await _repo.getCategories();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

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