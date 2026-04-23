import 'dart:convert';

import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:get_x/get_rx/src/rx_types/rx_types.dart';
import 'package:get_x/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:meal_app/controllers/meal_controller.dart';

class MealDetail {
  final String mealId;
  final String strMeal;
  final String strCategory;
  final String strArea;
  final String strInstructions;
  final String strMealThumb;

  MealDetail({
    required this.mealId,
    required this.strMeal,
    required this.strCategory,
    required this.strArea,
    required this.strInstructions,
    required this.strMealThumb,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    return MealDetail(
      mealId: json['mealId'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strCategory: json['strCategory'] ?? '',
      strArea: json['strArea'] ?? '',
      strInstructions: json['strInstructions'] ?? '',
      strMealThumb: json['strMealThumb'] ?? '',
    );
  }
}

class MealDetailController extends GetxController {
  final String mealId;
  MealDetailController(this.mealId);
  var mealDetail = Rxn<MealDetail>();
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMealDetail();
  }

  void fetchMealDetail() async {
    await Future.delayed(Duration(seconds: 2));
    try {
      final response = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/lookup.php?i=$mealId',
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List list = data['meals'];

        if (list.isNotEmpty) {
          mealDetail.value = MealDetail.fromJson(list[0]);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch meal details: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
