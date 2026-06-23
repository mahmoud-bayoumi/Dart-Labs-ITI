import 'package:flutter/material.dart';
import 'package:eventer_app/data/models/ticket_model.dart';
import 'package:eventer_app/data/models/user_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';

/// ViewModel for the My Profile screen.
class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel() {
    _load();
  }

  final _repo = const EventRepositoryImpl();

  bool _isLoading = true;
  UserModel? _user;
  List<TicketModel> _tickets = [];
  String? _error;

  bool get isLoading => _isLoading;
  UserModel? get user => _user;
  List<TicketModel> get tickets => _tickets;
  String? get error => _error;

  Future<void> _load() async {
    _isLoading = true;
    notifyListeners();
    try {
      _user = await _repo.getCurrentUser();
      _tickets = await _repo.getUserTickets();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}