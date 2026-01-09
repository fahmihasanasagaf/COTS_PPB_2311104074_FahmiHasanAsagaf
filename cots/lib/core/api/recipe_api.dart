import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/recipe.dart';

class RecipeApi {
  static const String baseUrl =
      'https://rpblbedyqmnzpowbumzd.supabase.co/rest/v1/recipes';

  static const String apiKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJwYmxiZWR5cW1uenBvd2J1bXpkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgxMjcxMjYsImV4cCI6MjA3MzcwMzEyNn0.QaMJlyqhZcPorbFUpImZAynz3o2l0xDfq_exf2wUrTs';

  /// 👉 INI GET
  static Future<List<Recipe>> getRecipes() async {
    final response = await http.get(
      Uri.parse('$baseUrl?select=*'),
      headers: {
        'apikey': apiKey,
        'Authorization': 'Bearer $apiKey',
      },
    );

    final List data = json.decode(response.body);
    return data.map((e) => Recipe.fromJson(e)).toList();
  }

  /// POST
  static Future<void> addRecipe(Map<String, dynamic> body) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {
        'apikey': apiKey,
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
        'Prefer': 'return=representation',
      },
      body: jsonEncode(body),
    );
  }

  static Future<void> deleteRecipe(int id) async {
  await http.delete(
    Uri.parse('$baseUrl?id=eq.$id'),
    headers: {
      'apikey': apiKey,
      'Authorization': 'Bearer $apiKey',
    },
  );
}
}

