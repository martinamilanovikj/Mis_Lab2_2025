import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<MealDetail> mealFuture;

  @override
  void initState() {
    super.initState();
    mealFuture = ApiService.fetchMealDetails(widget.mealId);
  }

void openYoutubeLink(String url) async {
  final Uri uri = Uri.parse(url.trim());


  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    try {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open YouTube link')),
      );
    }
  }
}
void checkYoutubeAvailability(String url) async {
  final uri = Uri.parse(url.trim());

  bool canLaunch = await canLaunchUrl(uri);
  if (canLaunch) {
    print("Има апликација која може да го отвори линкот!");
  } else {
    print("Нема апликација за отворање на линкот на овој уред.");
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Details'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: FutureBuilder<MealDetail>(
        future: mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('Meal not found'));
          }

          final meal = snapshot.data!;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Meal image
                  Container(
                    height: 220,
                    decoration: BoxDecoration(
                      image: meal.thumbnail.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(meal.thumbnail),
                              fit: BoxFit.cover,
                            )
                          : null,
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: meal.thumbnail.isEmpty
                        ? const Icon(Icons.fastfood, size: 50, color: Colors.grey)
                        : null,
                  ),
                  const SizedBox(height: 16),

                  Text(
                    meal.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

              
                  if (meal.instructions.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Instructions:',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          meal.instructions,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),

                
                  if (meal.youtube.isNotEmpty)
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () => openYoutubeLink(meal.youtube),
                      icon: const Icon(Icons.video_library),
                      label: const Text(
                        "Watch on YouTube",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
