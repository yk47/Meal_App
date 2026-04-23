import 'package:flutter/material.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:get_x/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:meal_app/controllers/meal_controller.dart' show MealController;
import 'package:meal_app/screens/meal_details_screen.dart';

class MealScreen extends StatefulWidget {
  final String category;
  const MealScreen({super.key, required this.category});

  @override
  State<MealScreen> createState() => _MealScreenState();
}

class _MealScreenState extends State<MealScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MealController(widget.category));
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          onChanged: (value) {
            controller.searchMeals(value);
          },
          decoration: InputDecoration(
            hintText: 'Search meals...',
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search),
          ),
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shuffle),
            onPressed: () {
              controller.getRandomMeal();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final data = controller.searchResults.isNotEmpty
            ? controller.searchResults
            : controller.meals;
        return GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final meal = data[index];
            return GestureDetector(
              onTap: () {
                // Handle meal tap, e.g., navigate to meal details
                Get.to(() => MealDetailsScreen(mealId: meal.idMeal));
              },
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                      child: Image.network(
                        meal.strMealThumb,
                        height: 100,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        meal.strMeal,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
