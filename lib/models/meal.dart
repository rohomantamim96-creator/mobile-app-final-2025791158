import 'dart:convert';

class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    final List<String> parsedIngredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        final cleanIngredient = ingredient.toString().trim();
        final cleanMeasure = (measure ?? '').toString().trim();
        final combined = cleanMeasure.isEmpty
            ? cleanIngredient
            : '$cleanMeasure $cleanIngredient';
        parsedIngredients.add(combined);
      }
    }

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      ingredients: parsedIngredients,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
      'ingredients': ingredients,
    };
  }

  factory Meal.fromSavedJson(Map<String, dynamic> json) {
    final rawIngredients = json['ingredients'];
    final List<String> savedIngredients = rawIngredients is List
        ? rawIngredients.map((item) => item.toString()).toList()
        : const [];

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      ingredients: savedIngredients,
    );
  }

  String encode() => jsonEncode(toJson());

  factory Meal.decode(String source) =>
      Meal.fromSavedJson(jsonDecode(source) as Map<String, dynamic>);
}