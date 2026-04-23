import 'dart:convert';

import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:get_x/get_rx/src/rx_types/rx_types.dart';
import 'package:get_x/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:meal_app/models/categories.dart';

class CategoryController extends GetxController {
  var categories = <String>[].obs;
  var isLoading = true.obs;

  void onInit() {
    super.onInit();
    fetchCategories();
  }

  void fetchCategories() async {
    await Future.delayed(Duration(seconds: 2));
    try {
      isLoading.value = false;
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
      );

      if (response.statusCode == 200) {
        // Parse the response and update categories
        // For simplicity, we'll just add some dummy categories
        final data = jsonDecode(response.body);
        final List list = data['categories'];

        categories.value = list
            .map((e) => Categories.fromJson(e).strCategory!)
            .toList();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch categories: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void addCategory(String category) {
    categories.add(category);
  }

  void removeCategory(String category) {
    categories.remove(category);
  }
}
