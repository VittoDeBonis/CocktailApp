class FavoriteButtonState {
  final String id;
  final String title;
  final String imageUrl;
  final bool isFavorite;

  const FavoriteButtonState({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.isFavorite = false,
  });

  FavoriteButtonState copyWith({
    String? id,
    String? title,
    String? imageUrl,
    bool? isFavorite,
  }) {
    return FavoriteButtonState(
      id: id ?? this.id,
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}