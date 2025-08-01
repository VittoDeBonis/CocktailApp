import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cocktail.dart';

class CocktailRepository {
  final String apiUrl = 'https://drive.google.com/uc?export=download&id=1YvertaR4lc01xOLv5woc4lLedFrCjtUX';

  Future<List<Cocktail>> fetchCocktails() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Cocktail.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load cocktails');
      }
    } catch (e) {
      throw Exception('Error fetching cocktails: $e');
    }
  }
}