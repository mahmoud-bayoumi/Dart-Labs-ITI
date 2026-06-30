part of 'event_details_cubit.dart';

sealed class EventDetailsState extends Equatable {
  const EventDetailsState();
  @override
  List<Object?> get props => [];
}

final class EventDetailsLoading extends EventDetailsState {
  const EventDetailsLoading();
}

final class EventDetailsLoaded extends EventDetailsState {
  const EventDetailsLoaded({required this.event, this.organizer});
  final EventModel event;
  final UserModel? organizer;
  @override
  List<Object?> get props => [event, organizer];
}

final class EventDetailsFailure extends EventDetailsState {
  const EventDetailsFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}