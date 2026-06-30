import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';
part 'see_all_state.dart';

class SeeAllCubit extends Cubit<SeeAllState> {
  SeeAllCubit(this._type) : super(const SeeAllLoading()) {
    _load();
  }

  final String _type;
  final _repo = EventRepositoryImpl();

  Future<void> _load() async {
    emit(const SeeAllLoading());
    try {
      final List<EventModel> events;
      if (_type == 'upcoming') {
        events = await _repo.getUpcomingEvents();
      } else if (_type == 'nearby') {
        events = await _repo.getNearbyEvents();
      } else {
        events = await _repo.getEvents();
      }
      emit(SeeAllLoaded(events));
    } catch (e) {
      emit(SeeAllFailure(e.toString()));
    }
  }

  Future<void> refresh() => _load();
}
