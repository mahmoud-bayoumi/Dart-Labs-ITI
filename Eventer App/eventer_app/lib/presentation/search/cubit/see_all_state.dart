part of 'see_all_cubit.dart';

sealed class SeeAllState extends Equatable {
  const SeeAllState();
  @override
  List<Object?> get props => [];
}

final class SeeAllLoading extends SeeAllState {
  const SeeAllLoading();
}

final class SeeAllLoaded extends SeeAllState {
  const SeeAllLoaded(this.events);
  final List<EventModel> events;
  @override
  List<Object?> get props => [events];
}

final class SeeAllFailure extends SeeAllState {
  const SeeAllFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
