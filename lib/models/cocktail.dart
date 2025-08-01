class Cocktail {
  final String idDrink;
  final String strDrink;
  final String strDrinkThumb;
  final String category;
  final bool isAlcoholic;
  final String? title;
  final String? imageUrl;

  Cocktail({
    required this.idDrink,
    required this.strDrink,
    required this.strDrinkThumb,
    required this.category,
    required this.isAlcoholic,
    this.title,
    this.imageUrl
  });

  factory Cocktail.fromJson(Map<String, dynamic> json) {
    return Cocktail(
      idDrink: json['idDrink'],
      strDrink: json['strDrink'],
      strDrinkThumb: json['strDrinkThumb'],
      category: json['strCategory'] ?? 'Unknown',
      isAlcoholic: json['strAlcoholic'] == 'Alcoholic',
    );
  }
}
