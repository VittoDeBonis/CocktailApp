import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../repositories/cocktail_repository.dart';
import '../../../../components/cocktail_card.dart';
import 'explore_cubit.dart';
import 'explore_state.dart';

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return  const ExploreView();
  }
}

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          width: double.infinity,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Center(
            child: TextField(
              onChanged: (query) {
                context.read<ExploreCubit>().applyFilters(searchQuery: query);
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () => showFilterDialog(context),
                ),
                hintText: 'Cerca cocktail...',
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<ExploreCubit, ExploreState>(
        builder: (context, state) {
          switch (state.status) {
            case ExploreStatus.initial:
            case ExploreStatus.loading:
              return const Center(child: CircularProgressIndicator());

            case ExploreStatus.error:
              return Center(
                child: Text(state.errorMessage ?? 'Errore nel caricamento.'),
              );
            case ExploreStatus.success:
              if (state.filteredCocktails.isEmpty) {
                return const Center(
                  child: Text(
                    'Nessun cocktail trovato. Prova a modificare i filtri.',
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.75,
                ),
                itemCount: state.filteredCocktails.length,
                itemBuilder: (context, index) {
                  final cocktail = state.filteredCocktails[index];
                  return CocktailCard(cocktail: cocktail);
                },
              );
          }
        },
      ),
    );
  }
}
