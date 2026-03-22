import 'package:flutter/material.dart';
import 'package:grabber/models/category_model.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.category});
  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          clipBehavior: Clip.antiAlias,
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(color: Colors.grey.shade200),
            child: Center(
              child: Image.asset(
                'assets/category/vegetables.png',
                width: 60,
                height: 60,
              ),
            ),
          ),
        ),
        Text(category.name),
      ],
    );
  }
}
