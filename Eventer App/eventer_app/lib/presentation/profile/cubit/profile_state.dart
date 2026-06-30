part of 'profile_cubit.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();
  @override
  List<Object?> get props => [];
}

final class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

final class ProfileLoaded extends ProfileState {
  const ProfileLoaded({
    required this.user,
    required this.tickets,
    this.tabIndex = 0,
  });

  final UserModel user;
  final List<TicketModel> tickets;
  /// Currently selected tab (0 = About, 1 = Events, 2 = Reviews, 3 = Saved).
  final int tabIndex;

  ProfileLoaded copyWith({
    UserModel? user,
    List<TicketModel>? tickets,
    int? tabIndex,
  }) =>
      ProfileLoaded(
        user: user ?? this.user,
        tickets: tickets ?? this.tickets,
        tabIndex: tabIndex ?? this.tabIndex,
      );

  @override
  List<Object?> get props => [user, tickets, tabIndex];
}

final class ProfileFailure extends ProfileState {
  const ProfileFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}