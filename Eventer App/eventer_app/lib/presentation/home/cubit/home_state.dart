part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.upcomingEvents,
    required this.nearbyEvents,
    required this.categories,
    required this.selectedCategoryId,
  });
  final List<EventModel> upcomingEvents;
  final List<EventModel> nearbyEvents;
  final List<CategoryModel> categories;
  final String selectedCategoryId;

  HomeLoaded copyWith({
    List<EventModel>? upcomingEvents,
    List<EventModel>? nearbyEvents,
    List<CategoryModel>? categories,
    String? selectedCategoryId,
  }) =>
      HomeLoaded(
        upcomingEvents: upcomingEvents ?? this.upcomingEvents,
        nearbyEvents: nearbyEvents ?? this.nearbyEvents,
        categories: categories ?? this.categories,
        selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      );

  @override
  List<Object?> get props =>
      [upcomingEvents, nearbyEvents, categories, selectedCategoryId];
}

final class HomeFailure extends HomeState {
  const HomeFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}