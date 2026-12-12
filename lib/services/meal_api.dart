import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final uri = Uri.parse('$baseUrl/categories.php');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories (HTTP ${response.statusCode})');
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body) as Map<String, dynamic>;
    final dynamic rawCategories = data['categories'];

    if (rawCategories is! List) {
      return [];
    }

    return rawCategories
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String categoryName) async {
    final uri = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeQueryComponent(categoryName)}',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals (HTTP ${response.statusCode})');
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body) as Map<String, dynamic>;
    final dynamic rawMeals = data['meals'];

    if (rawMeals == null || rawMeals is! List) {
      return [];
    }

    return rawMeals
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Meal> fetchMealDetail(String mealId) async {
    final uri = Uri.parse(
      '$baseUrl/lookup.php?i=${Uri.encodeQueryComponent(mealId)}',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load recipe details (HTTP ${response.statusCode})');
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body) as Map<String, dynamic>;
    final dynamic rawMeals = data['meals'];

    if (rawMeals == null || rawMeals is! List || rawMeals.isEmpty) {
      throw Exception('Recipe not found.');
    }

    return Meal.fromJson(rawMeals.first as Map<String, dynamic>);
  }

  Future<List<Meal>> searchMealsByName(String query) async {
    final uri = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeQueryComponent(query.trim())}',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Search failed (HTTP ${response.statusCode})');
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body) as Map<String, dynamic>;
    final dynamic rawMeals = data['meals'];

    if (rawMeals == null || rawMeals is! List) {
      return [];
    }

    return rawMeals
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}