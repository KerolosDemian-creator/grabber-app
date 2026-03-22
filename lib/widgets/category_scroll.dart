import 'package:flutter/material.dart';
import 'package:grabber/models/category_model.dart';
import 'package:grabber/widgets/category_item.dart';

class CategoryScroll extends StatelessWidget {
  CategoryScroll({super.key});
  List<CategoryModel> categories = [
    CategoryModel(image: 'assets/category/fruits.png', name: 'Fruits'),
    CategoryModel(image: 'assets/category/milkAndEgg.png', name: 'Milk & egg'),
    CategoryModel(image: 'assets/category/beverages.png', name: 'Beverages'),
    CategoryModel(image: 'assets/category/vegetables.png', name: 'Vegetables'),
    CategoryModel(image: 'assets/category/laundry.png', name: 'laundry'),
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 25,
          children: [
            CategoryItem(category: categories[0]),
            CategoryItem(category: categories[1]),
            CategoryItem(category: categories[2]),
            CategoryItem(category: categories[3]),
            CategoryItem(category: categories[4]),
          ],
        ),
      ),
    );
  }
}
