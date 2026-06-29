import 'package:flutter/material.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/data/models/ticket_model.dart';
import 'package:eventer_app/data/models/user_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';

/// ViewModel for the My Profile screen.
/// Loads the current user from [StorageService] (real sign-up data) and
/// falls back to dummy data only when no account exists.
class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel() {
    _load();
  }

  final _repo = EventRepositoryImpl();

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
    _error = null;
    notifyListeners();
    try {
      // Load the real signed-up user from SharedPreferences first.
      final savedUser = await StorageService.instance.getSignedUpUser();
      if (savedUser != null && savedUser['email']!.isNotEmpty) {
        _user = UserModel(
          id: 'current',
          name: savedUser['name'] ?? 'User',
          email: savedUser['email'] ?? '',
          avatarUrl: 'https://i.pravatar.cc/150?img=12',
          bio: 'Event enthusiast. Always looking for the next great experience.',
          followerCount: 241,
          followingCount: 532,
          eventCount: 3,
        );
      } else {
        // Fallback: use dummy current user (e.g., during development)
        _user = await _repo.getCurrentUser();
      }
      _tickets = await _repo.getUserTickets();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Call this to reload after the user updates their profile.
  Future<void> refresh() => _load();
}