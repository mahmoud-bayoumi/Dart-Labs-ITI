import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/models/user_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';
part 'event_details_state.dart';

class EventDetailsCubit extends Cubit<EventDetailsState> {
  EventDetailsCubit(this._eventId) : super(const EventDetailsLoading()) {
    _load();
  }

  final String _eventId;
  final _repo = EventRepositoryImpl();

  Future<void> _load() async {
    emit(const EventDetailsLoading());
    try {
      final event = await _repo.getEventById(_eventId);
      if (event == null) {
        emit(const EventDetailsFailure('Event not found.'));
        return;
      }
      final organizer = await _repo.getUserById(event.organizerId);
      emit(EventDetailsLoaded(event: event, organizer: organizer));
    } catch (e) {
      emit(EventDetailsFailure(e.toString()));
    }
  }
}