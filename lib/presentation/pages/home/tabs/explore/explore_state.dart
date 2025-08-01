import '../../../../../models/cocktail.dart';

enum ExploreStatus { initial, loading, success, error }

class ExploreState {
  final ExploreStatus status;
  final List<Cocktail> cocktails;
  final List<Cocktail> filteredCocktails;
  final String searchQuery;
  final String? selectedCategory;
  final bool? isAlcoholic;
  final String? errorMessage;
  final List<String> categories;

  const ExploreState({
    this.status = ExploreStatus.initial,
    this.cocktails = const [],
    this.filteredCocktails = const [],
    this.searchQuery = '',
    this.selectedCategory,
    this.isAlcoholic,
    this.errorMessage,
    this.categories = const [],
  });

  ExploreState copyWith({
    ExploreStatus? status,
    List<Cocktail>? cocktails,
    List<Cocktail>? filteredCocktails,
    String? searchQuery,
    String? selectedCategory,
    bool? isAlcoholic,
    String? errorMessage,
    List<String>? categories,
  }) {
    return ExploreState(
      status: status ?? this.status,
      cocktails: cocktails ?? this.cocktails,
      filteredCocktails: filteredCocktails ?? this.filteredCocktails,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isAlcoholic: isAlcoholic ?? this.isAlcoholic,
      errorMessage: errorMessage ?? this.errorMessage,
      categories: categories ?? this.categories,
    );
  }
}