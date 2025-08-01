import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'favorite_button_state.dart';

class FavoriteButtonCubit extends Cubit<FavoriteButtonState> {
  static const String prefsKey = 'favorites';

  FavoriteButtonCubit({
    required String id,
    required String title,
    required String imageUrl,
  }) : super(FavoriteButtonState(
    id: id,
    title: title,
    imageUrl: imageUrl,
  )) {
    checkIfFavorite();
  }

  Future<void> checkIfFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(prefsKey) ?? [];

    final isFavorite = favoritesJson.any((item) {
      final Map<String, dynamic> saved = json.decode(item);
      return saved['id'] == state.id;
    });

    emit(state.copyWith(isFavorite: isFavorite));
  }

  Future<void> toggleFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(prefsKey) ?? [];

    final cocktail = {
      'id': state.id,
      'title': state.title,
      'imageUrl': state.imageUrl,
    };

    if (state.isFavorite) {
      favoritesJson.removeWhere((item) {
        final Map<String, dynamic> saved = json.decode(item);
        return saved['id'] == state.id;
      });
    } else {
      favoritesJson.add(json.encode(cocktail));
    }

    await prefs.setStringList(prefsKey, favoritesJson);
    emit(state.copyWith(isFavorite: !state.isFavorite));
  }
}