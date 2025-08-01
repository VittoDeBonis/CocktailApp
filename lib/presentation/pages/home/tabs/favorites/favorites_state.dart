abstract class FavoritesState {
  final List<Map<String, dynamic>> favorites;

  const FavoritesState(this.favorites);
}

class FavoritesInitial extends FavoritesState {
  const FavoritesInitial() : super(const []);
}

class FavoritesLoaded extends FavoritesState {
  const FavoritesLoaded(List<Map<String, dynamic>> favorites) : super(favorites);
}