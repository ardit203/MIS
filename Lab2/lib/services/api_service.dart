import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(Uri.parse('$baseUrl/$path'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load data');
    }

    return jsonDecode(response.body);
  }

  Future<List<Category>> getCategories() async {
    final data = await _get('categories.php');
    return (data['categories'] as List)
        .map((item) => Category.fromJson(item))
        .toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await _get(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    final List meals = data['meals'] ?? [];
    return meals.map((item) => Meal.fromJson(item)).toList();
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    final List meals = data['meals'] ?? [];
    return meals
        .where((item) => item['strCategory'] == category)
        .map((item) => Meal.fromJson(item))
        .toList();
  }

  Future<MealDetail> getMealById(String id) async {
    final data = await _get('lookup.php?i=$id');
    return MealDetail.fromJson(data['meals'][0]);
  }

  Future<MealDetail> getRandomMeal() async {
    final data = await _get('random.php');
    return MealDetail.fromJson(data['meals'][0]);
  }
}
