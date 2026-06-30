part of 'search_cubit.dart';

sealed class SearchState extends Equatable {
  const SearchState();
  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {
  const SearchInitial({
    required this.categories,
    required this.results,
    this.selectedCategoryId = 'all',
  });
  final List<CategoryModel> categories;
  final List<EventModel> results;
  final String selectedCategoryId;

  SearchInitial copyWith({
    List<CategoryModel>? categories,
    List<EventModel>? results,
    String? selectedCategoryId,
  }) =>
      SearchInitial(
        categories: categories ?? this.categories,
        results: results ?? this.results,
        selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      );

  @override
  List<Object?> get props => [categories, results, selectedCategoryId];
}

final class SearchLoading extends SearchState {
  const SearchLoading();
}

final class SearchLoaded extends SearchState {
  const SearchLoaded({
    required this.results,
    required this.categories,
    required this.selectedCategoryId,
    required this.query,
  });
  final List<EventModel> results;
  final List<CategoryModel> categories;
  final String selectedCategoryId;
  final String query;
  @override
  List<Object?> get props => [results, categories, selectedCategoryId, query];
}

final class SearchFailure extends SearchState {
  const SearchFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}