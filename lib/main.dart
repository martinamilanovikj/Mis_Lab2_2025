import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'screens/random_meal_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meals App',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const CategoriesScreen(),
      routes: {
        '/random': (context) => const RandomMealScreen(),
      },
    );
  }
}
