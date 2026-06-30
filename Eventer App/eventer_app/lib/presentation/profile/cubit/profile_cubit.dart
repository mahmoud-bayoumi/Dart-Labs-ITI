import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/core/utils/storage_service.dart';
import 'package:eventer_app/data/models/ticket_model.dart';
import 'package:eventer_app/data/models/user_model.dart';
import 'package:eventer_app/data/repositories/event_repository_impl.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(const ProfileLoading()) {
    _load();
  }

  final _repo = EventRepositoryImpl();

  Future<void> _load() async {
    emit(const ProfileLoading());
    try {
      final savedUser = await StorageService.instance.getSignedUpUser();
      final UserModel user;
      if (savedUser != null && (savedUser['email']?.isNotEmpty ?? false)) {
        user = UserModel(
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
        user = (await _repo.getCurrentUser())!;
      }
      final tickets = await _repo.getUserTickets();
      emit(ProfileLoaded(user: user, tickets: tickets));
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }

  /// Switch the active profile tab. Only valid when already loaded.
  void selectTab(int index) {
    final current = state;
    if (current is ProfileLoaded) {
      emit(current.copyWith(tabIndex: index));
    }
  }

  Future<void> refresh() => _load();
}