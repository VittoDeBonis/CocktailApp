import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../theme/colors.dart';
import '../../../detail/cocktail_detail_screen.dart';
import 'favorites.cubit.dart';
import 'favorites_state.dart';

class FavoritesTab extends StatelessWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoritesCubit()..loadFavorites(),
      child: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.favorites.isEmpty) {
            return const Center(
              child: Text(
                'Aggiungi cocktail ai preferiti!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Titolo sopra la lista
              Padding(
                padding: const EdgeInsets.only(top: 60.0, left: 25.0),                child: Text(
                  'I tuoi Cocktail Preferiti',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkColor,
                    // Colore primario
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: state.favorites.length,
                  itemBuilder: (context, index) {
                    final cocktail = state.favorites[index];
                    return Card(
                      margin: const EdgeInsets.only(left: 23.0, right: 50.0, top: 19.0),
                      child: ListTile(
                        leading: cocktail['imageUrl'] != null
                            ? Image.network(
                          cocktail['imageUrl'],
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image),
                        )
                            : const Icon(Icons.local_bar),
                        title: Text(cocktail['title'] ?? 'Unknown Cocktail'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: AppColors.darkColor),
                          onPressed: () {
                            context
                                .read<FavoritesCubit>()
                                .removeFromFavorites(cocktail['id']);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Rimosso dai preferiti')),
                            );
                          },
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CocktailDetailScreen(
                                  id: cocktail['id']),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
