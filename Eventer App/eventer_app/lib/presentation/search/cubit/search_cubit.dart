import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/data/models/category_model.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';
part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit()
      : super(const SearchInitial(categories: [], results: [])) {
    _init();
  }

  final _repo = EventRepositoryImpl();

  Future<void> _init() async {
    try {
      final results = await Future.wait([
        _repo.getCategories(),
        _repo.getUpcomingEvents(),
      ]);
      emit(SearchInitial(
        categories: results[0] as List<CategoryModel>,
        results: results[1] as List<EventModel>,
      ));
    } catch (_) {}
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      _init();
      return;
    }
    final cats = _currentCategories;
    final selCat = _currentSelectedCategory;
    emit(const SearchLoading());
    try {
      final results = await _repo.searchEvents(query.trim());
      emit(SearchLoaded(
        results: results,
        categories: cats,
        selectedCategoryId: selCat,
        query: query.trim(),
      ));
    } catch (e) {
      emit(SearchFailure(e.toString()));
    }
  }

  void selectCategory(String id) {
    final s = state;
    if (s is SearchInitial) emit(s.copyWith(selectedCategoryId: id));
    if (s is SearchLoaded) {
      emit(SearchLoaded(
        results: s.results,
        categories: s.categories,
        selectedCategoryId: id,
        query: s.query,
      ));
    }
  }

  List<CategoryModel> get _currentCategories {
    final s = state;
    if (s is SearchInitial) return s.categories;
    if (s is SearchLoaded) return s.categories;
    return [];
  }

  String get _currentSelectedCategory {
    final s = state;
    if (s is SearchInitial) return s.selectedCategoryId;
    if (s is SearchLoaded) return s.selectedCategoryId;
    return 'all';
  }
}