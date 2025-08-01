import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(const FavoritesInitial());

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList('favorites') ?? [];

    final favorites = favoritesJson
        .map((item) => json.decode(item) as Map<String, dynamic>)
        .toList();

    emit(FavoritesLoaded(favorites));
  }

  Future<void> removeFromFavorites(String id) async {
    final currentState = state;
    if (currentState is FavoritesLoaded) {
      final updatedFavorites = List<Map<String, dynamic>>.from(currentState.favorites)
        ..removeWhere((cocktail) => cocktail['id'] == id);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        'favorites',
        updatedFavorites.map((item) => json.encode(item)).toList(),
      );

      emit(FavoritesLoaded(updatedFavorites));
    }
  }
}