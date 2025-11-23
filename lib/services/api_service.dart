import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String baseUrl = "https://www.themealdb.com/api/json/v1/1";

  static Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse("$baseUrl/categories.php"));
    final data = jsonDecode(response.body);

    return (data["categories"] as List)
        .map((json) => Category.fromJson(json))
        .toList();
  }

  static Future<List<Meal>> fetchMealsByCategory(String category) async {
    final response =
        await http.get(Uri.parse("$baseUrl/filter.php?c=$category"));
    final data = jsonDecode(response.body);

    return (data["meals"] as List)
        .map((json) => Meal.fromJson(json))
        .toList();
  }

  static Future<MealDetail> fetchMealDetails(String id) async {
    final response =
        await http.get(Uri.parse("$baseUrl/lookup.php?i=$id"));
    final data = jsonDecode(response.body);

    return MealDetail.fromJson(data["meals"][0]);
  }

  static Future<MealDetail> fetchRandomMeal() async {
    final response = await http.get(Uri.parse("$baseUrl/random.php"));
    final data = jsonDecode(response.body);

    return MealDetail.fromJson(data["meals"][0]);
  }
}
