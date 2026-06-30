import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/data/models/category_model.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeLoading()) {
    _load();
  }

  final _repo = EventRepositoryImpl();
  static const String _defaultCategory = 'sport';

  Future<void> _load({String categoryId = _defaultCategory}) async {
    emit(const HomeLoading());
    try {
      final results = await Future.wait([
        _repo.getUpcomingEvents(),
        _repo.getEventsByCategory(categoryId),
        _repo.getCategories(),
      ]);
      emit(HomeLoaded(
        upcomingEvents: results[0] as List<EventModel>,
        nearbyEvents: results[1] as List<EventModel>,
        categories: results[2] as List<CategoryModel>,
        selectedCategoryId: categoryId,
      ));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }

  Future<void> selectCategory(String id) async {
    final current = state;
    if (current is! HomeLoaded) return;
    emit(current.copyWith(selectedCategoryId: id));
    try {
      final events = await _repo.getEventsByCategory(id);
      final updated = state;
      if (updated is HomeLoaded) {
        emit(updated.copyWith(nearbyEvents: events));
      }
    } catch (_) {}
  }

  Future<void> refresh() => _load(
      categoryId: state is HomeLoaded
          ? (state as HomeLoaded).selectedCategoryId
          : _defaultCategory);
}