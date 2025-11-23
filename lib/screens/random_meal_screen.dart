import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_detail.dart';

class RandomMealScreen extends StatelessWidget {
  const RandomMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Random Meal"),backgroundColor: Colors.deepOrangeAccent),
      body: FutureBuilder(
        future: ApiService.fetchRandomMeal(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final meal = snapshot.data as MealDetail;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Image.network(meal.thumbnail),
                const SizedBox(height: 16),
                Text(meal.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("Category: ${meal.category}",
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                Text(meal.instructions),
              ],
            ),
          );
        },
      ),
    );
  }
}
