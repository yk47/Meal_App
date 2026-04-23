import 'package:flutter/material.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:meal_app/controllers/category_controller.dart';
import 'package:meal_app/models/categories.dart';

class CategoryCard extends StatefulWidget {
  CategoryCard({super.key, required this.item});
  final CategoryController controller = Get.put(CategoryController());
  final Categories item;
  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              widget.item.strCategoryThumb!,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          ListTile(
            title: Text(widget.item.strCategory!),
            subtitle: Text(widget.item.strCategoryDescription!),
          ),
        ],
      ),
    );
  }
}
