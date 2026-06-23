import 'package:flutter/material.dart';
import 'package:eventer_app/data/models/category_model.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';

/// ViewModel for the Search screen.
class SearchViewModel extends ChangeNotifier {
  SearchViewModel() {
    _loadCategories();
    _loadAllEvents();
  }

  final _repo = const EventRepositoryImpl();

  bool _isLoading = false;
  bool _hasSearched = false;
  List<EventModel> _results = [];
  List<CategoryModel> _categories = [];
  String _selectedCategoryId = 'all';
  String? _error;

  bool get isLoading => _isLoading;
  bool get hasSearched => _hasSearched;
  List<EventModel> get results => _results;
  List<CategoryModel> get categories => _categories;
  String get selectedCategoryId => _selectedCategoryId;
  String? get error => _error;

  Future<void> _loadCategories() async {
    _categories = await _repo.getCategories();
    notifyListeners();
  }

  Future<void> _loadAllEvents() async {
    _isLoading = true;
    notifyListeners();
    try {
      _results = await _repo.getUpcomingEvents();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) return;
    _isLoading = true;
    _hasSearched = true;
    notifyListeners();
    try {
      _results = await _repo.searchEvents(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(String id) {
    _selectedCategoryId = id;
    notifyListeners();
  }

  /// Convenience method for binding text field changes.
  void onQueryChanged(String query) => search(query);
}