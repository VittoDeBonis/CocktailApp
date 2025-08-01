// explore_cubit.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../models/cocktail.dart';
import '../../../../../repositories/cocktail_repository.dart';
import 'explore_state.dart';

class ExploreCubit extends Cubit<ExploreState> {
  final CocktailRepository repository;

  ExploreCubit(this.repository) : super(const ExploreState());

  Future<void> loadCocktails() async {
    emit(state.copyWith(status: ExploreStatus.loading));

    try {
      final cocktails = await repository.fetchCocktails();
      final categories = _extractCategories(cocktails);

      emit(state.copyWith(
        status: ExploreStatus.success,
        cocktails: cocktails,
        filteredCocktails: cocktails,
        categories: categories,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: ExploreStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  List<String> _extractCategories(List<Cocktail> cocktails) {
    return cocktails
        .map((c) => c.category)
        .toSet()
        .toList()
      ..sort();
  }

  void applyFilters({
    String? searchQuery,
    String? category,
    bool? isAlcoholic,
  }) {
    searchQuery = searchQuery ?? state.searchQuery;
    category = category ?? state.selectedCategory;
    isAlcoholic = isAlcoholic ?? state.isAlcoholic;

    var filtered = state.cocktails;

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((cocktail) => cocktail.strDrink
          .toLowerCase()
          .contains(searchQuery!.toLowerCase()))
          .toList();
    }

    if (category != null && category.isNotEmpty) {
      filtered = filtered
          .where((cocktail) => cocktail.category == category)
          .toList();
    }

    if (isAlcoholic != null) {
      filtered = filtered
          .where((cocktail) => cocktail.isAlcoholic == isAlcoholic)
          .toList();
    }

    emit(state.copyWith(
      filteredCocktails: filtered,
      searchQuery: searchQuery,
      selectedCategory: category,
      isAlcoholic: isAlcoholic,
    ));
  }

  void resetFilters() {
    emit(state.copyWith(
      filteredCocktails: state.cocktails,
      searchQuery: '',
      selectedCategory: null,
      isAlcoholic: null,
    ));
  }
}


void showFilterDialog(BuildContext context) {
  final exploreCubit = context.read<ExploreCubit>();
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return BlocBuilder<ExploreCubit, ExploreState>(
        builder: (context, state) {
          return AlertDialog(
            title: const Text('Filtra Cocktail'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Categoria:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: state.selectedCategory,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    hint: const Text('Seleziona categoria'),
                    isExpanded: true,
                    items: [
                      const DropdownMenuItem<String>(
                        value: '',
                        child: Text('Tutte le categorie'),
                      ),
                      ...state.categories.map((category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }),
                    ],
                    onChanged: (String? newValue) {
                      context.read<ExploreCubit>().applyFilters(
                        category: newValue?.isEmpty ?? true ? null : newValue,
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text('Tipo:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  SegmentedButton<bool?>(
                    segments: const [
                      ButtonSegment<bool?>(
                        value: true,
                        label: Text('Alcolico'),
                      ),
                      ButtonSegment<bool?>(
                        value: false,
                        label: Text('Analcolico'),
                      ),
                    ],
                    selected: {state.isAlcoholic},
                    onSelectionChanged: (Set<bool?> selection) {
                      if (selection.isEmpty) return;
                      context.read<ExploreCubit>().applyFilters(
                        isAlcoholic: selection.first,
                      );
                    },
                    multiSelectionEnabled: false,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  context.read<ExploreCubit>().resetFilters();
                  Navigator.of(context).pop();
                },
                child: const Text('Reset'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Chiudi'),
              ),
            ],
          );
        },
      );
    },
  );
}