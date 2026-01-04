import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/meal.dart';

// Provider for the API Service
final apiProvider = Provider((ref) => ApiService());

class ApiService {
  final String baseUrl = 'https://meal-db-sandy.vercel.app';
  // Replace this with your unique GUID from guidgenerator.com
  final String guid = 'YOUR-UNIQUE-GUID-HERE';

  Future<List<Meal>> fetchMeals() async {
    final response = await http.get(
      Uri.parse('$baseUrl/meals'),
      headers: {'X-DB-NAME': guid},
    );

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((item) => Meal.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }
}

// FutureProvider to fetch meals for the UI
final mealsProvider = FutureProvider<List<Meal>>((ref) async {
  return ref.watch(apiProvider).fetchMeals();
});