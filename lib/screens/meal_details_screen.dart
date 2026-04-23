import 'package:flutter/material.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:get_x/get_state_manager/get_state_manager.dart';
import 'package:meal_app/controllers/meal_detail_controller.dart';
import 'package:share_plus/share_plus.dart';

class MealDetailsScreen extends StatefulWidget {
  final String mealId;
  const MealDetailsScreen({super.key, required this.mealId});

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MealDetailController(widget.mealId));
    return Scaffold(
      appBar: AppBar(
        title: Text('Meal Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () {
              // Implement share functionality here
              // For example, you can use the share_plus package to share meal details
              final meal = controller.mealDetail.value;
              if (meal != null) {
                SharePlus.instance.share(
                  ShareParams(
                    text:
                        'Check out this meal: ${meal.strMeal}\nInstructions: ${meal.strInstructions}',
                  ),
                );
                // Use the share_plus package to share the text
                // Share.share(shareText);
              }
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        final meal = controller.mealDetail.value;
        if (meal == null) {
          return Center(child: Text('Meal details not found'));
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(meal.strMealThumb),
              SizedBox(height: 16),
              Text(
                meal.strMeal,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(meal.strInstructions),
            ],
          ),
        );
      }),
    );
  }
}
