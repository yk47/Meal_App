import 'dart:convert';
import 'dart:math';

import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:get_x/get_rx/src/rx_types/rx_types.dart';
import 'package:get_x/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:meal_app/screens/meal_details_screen.dart';

class Meal {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;

  Meal({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strMealThumb: json['strMealThumb'] ?? '',
    );
  }
}

class MealController extends GetxController {
  final String category;
  MealController(this.category);
  var meals = <Meal>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMeals();
  }

  void fetchMeals() async {
    await Future.delayed(Duration(seconds: 2));
    try {
      isLoading.value = false;
      final response = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/filter.php?c=$category',
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List list = data['meals'];

        meals.value = list.map((e) => Meal.fromJson(e)).toList();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch categories: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void getRandomMeal() async {
    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final meal = data['meals'][0];
        final mealId = meal['idMeal'];

        Get.to(() => MealDetailsScreen(mealId: mealId));
      } else {
        Get.snackbar('No Meals', 'No meals available for this category');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch random meal: $e');
    } finally {
      isLoading.value = false;
    }
  }

  var searchResults = <Meal>[].obs;
  var isSearching = false.obs;

  void searchMeals(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      isSearching.value = false;
      return;
    }
    try {
      isSearching.value = true;
      final response = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/search.php?s=$query',
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List mealsList = data['meals'] ?? [];
        searchResults.value = mealsList.map((e) => Meal.fromJson(e)).toList();
      } else {
        searchResults.clear();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to search meals: $e');
      searchResults.clear();
    } finally {
      isSearching.value = false;
    }
  }
}
