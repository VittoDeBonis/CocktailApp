import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../components/favorite_button/favorite_button.dart';

class CocktailDetailScreen extends StatefulWidget {
  final String id;

  const CocktailDetailScreen({super.key, required this.id});

  @override
  State<CocktailDetailScreen> createState() => _CocktailDetailScreenState();
}

class _CocktailDetailScreenState extends State<CocktailDetailScreen> {
  Map<String, dynamic>? cocktailDetails;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchCocktailDetails();
  }

  Future<void> fetchCocktailDetails() async {
    final url =
        'https://www.thecocktaildb.com/api/json/v1/1/lookup.php?i=${widget.id}';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          cocktailDetails = data['drinks']?.first;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load cocktail details');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (cocktailDetails == null) {
      return const Scaffold(
        body: Center(child: Text('No details found')),
      );
    }

    final instructions = cocktailDetails!['strInstructionsIT'] ??
        cocktailDetails!['strInstructions'] ??
        'No instructions available';

    final ingredients = List.generate(
      15,
          (index) => cocktailDetails!['strIngredient${index + 1}'],
    ).where((ingredient) => ingredient != null && ingredient.isNotEmpty).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(cocktailDetails!['strDrink']),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              cocktailDetails!['strDrinkThumb'],
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.broken_image),
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  cocktailDetails!['strDrink'],
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                FavoriteButton(
                  id: widget.id,
                  title: cocktailDetails!['strDrink'],
                  imageUrl: cocktailDetails!['strDrinkThumb'],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Ingredients:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...ingredients.map((ingredient) => Text('- $ingredient')),
            const SizedBox(height: 16),
            const Text(
              'Instructions:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(instructions),
          ],
        ),
      ),
    );
  }
}
