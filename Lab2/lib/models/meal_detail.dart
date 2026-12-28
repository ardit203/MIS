import 'ingredient.dart';

class MealDetail {
  final String id;
  final String name;
  final String image;
  final String instructions;
  final String youtubeUrl;
  final List<Ingredient> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final List<Ingredient> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final String name = (json['strIngredient$i'] ?? '').trim();
      final String measure = (json['strMeasure$i'] ?? '').trim();

      if (name.isNotEmpty) {
        ingredients.add(Ingredient(name: name, measure: measure));
      }
    }

    return MealDetail(
      id: json['idMeal'],
      name: json['strMeal'],
      image: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
      youtubeUrl: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }
}
