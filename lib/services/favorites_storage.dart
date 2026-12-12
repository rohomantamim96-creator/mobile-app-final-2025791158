import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static const String _storageKey = 'saved_favorite_meals';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> encodedList = prefs.getStringList(_storageKey) ?? [];

    final List<Meal> meals = [];
    for (final item in encodedList) {
      try {
        meals.add(Meal.decode(item));
      } catch (_) {
        // Skip corrupted entry if present so the app never crashes
      }
    }
    return meals;
  }

  Future<bool> isFavorite(String mealId) async {
    final favorites = await loadFavorites();
    return favorites.any((meal) => meal.id == mealId);
  }

  Future<bool> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final currentFavorites = await loadFavorites();

    final exists = currentFavorites.any((item) => item.id == meal.id);
    if (exists) {
      currentFavorites.removeWhere((item) => item.id == meal.id);
    } else {
      currentFavorites.add(meal);
    }

    final List<String> encodedList =
        currentFavorites.map((item) => item.encode()).toList();
    await prefs.setStringList(_storageKey, encodedList);

    return !exists;
  }
}