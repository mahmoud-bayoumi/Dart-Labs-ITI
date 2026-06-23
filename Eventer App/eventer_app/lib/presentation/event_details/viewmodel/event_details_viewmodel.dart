import 'package:flutter/material.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/models/user_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';

/// ViewModel for the Event Details screen.
class EventDetailsViewModel extends ChangeNotifier {
  EventDetailsViewModel(this._eventId) {
    _load();
  }

  final String _eventId;
  final _repo = const EventRepositoryImpl();

  bool _isLoading = true;
  EventModel? _event;
  UserModel? _organizer;
  String? _error;

  bool get isLoading => _isLoading;
  EventModel? get event => _event;
  UserModel? get organizer => _organizer;
  String? get error => _error;

  Future<void> _load() async {
    _isLoading = true;
    notifyListeners();
    try {
      _event = await _repo.getEventById(_eventId);
      if (_event != null) {
        _organizer = await _repo.getUserById(_event!.organizerId);
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}