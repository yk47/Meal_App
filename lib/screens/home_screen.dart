import 'package:flutter/material.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:get_x/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x/route_manager.dart';
import 'package:meal_app/controllers/category_controller.dart';
import 'package:meal_app/models/categories.dart';
import 'package:meal_app/screens/login_screen.dart';

import 'package:meal_app/screens/meal_screen.dart';
import 'package:meal_app/widgets/category_card.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  final CategoryController controller = Get.put(CategoryController());
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              // Handle logout logic here
              Get.offAll(() => LoginScreen()); // Navigate back to login screen
            },
          ),
        ],
      ),
      body: Obx(() {
        if (widget.controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: widget.controller.categories.length,
          itemBuilder: (context, index) {
            final item = widget.controller.categories[index];
            return GestureDetector(
              onTap: () {
                // Handle category tap
                Get.to(() => MealScreen(category: item));
              },
              child: CategoryCard(
                item: Categories(
                  strCategory: item,
                  strCategoryThumb:
                      'https://www.themealdb.com/images/category/${item.toLowerCase()}.png',
                  strCategoryDescription: 'Description for $item',
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
