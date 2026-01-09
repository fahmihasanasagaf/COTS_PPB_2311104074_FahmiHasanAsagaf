import 'package:flutter/material.dart';
import '../core/api/recipe_api.dart';
import '../models/recipe.dart';

class RecipeProvider extends ChangeNotifier {
  List<Recipe> _recipes = [];
  bool _isLoading = false;

  List<Recipe> get recipes => _recipes;
  bool get isLoading => _isLoading;

  /// GET ALL RECIPES
  Future<void> fetchRecipes() async {
    _isLoading = true;
    notifyListeners();

    try {
      _recipes = await RecipeApi.getRecipes();
    } catch (e) {
      debugPrint('Error fetch recipes: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// ADD RECIPE
  Future<void> addRecipe({
    required String title,
    required String category,
    required String ingredients,
    required String steps,
    required String note,
  }) async {
    final body = {
      "title": title,
      "category": category,
      "ingredients": ingredients,
      "steps": steps,
      "note": note,
    };

    await RecipeApi.addRecipe(body);
    await fetchRecipes();
  }

  /// GET BY ID (DETAIL)
  Recipe getRecipeById(int id) {
    return _recipes.firstWhere((r) => r.id == id);
  }

  /// COUNT BY CATEGORY (DASHBOARD)
  int countByCategory(String category) {
    return _recipes.where((r) => r.category == category).length;
  }


  /// DELETE RECIPE
  Future<void> deleteRecipe(int id) async {
    await RecipeApi.deleteRecipe(id);
    await fetchRecipes();
  }
}
