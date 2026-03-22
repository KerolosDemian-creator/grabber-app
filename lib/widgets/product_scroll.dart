import 'package:flutter/material.dart';
import 'package:grabber/models/product_model.dart';
import 'package:grabber/widgets/product_item.dart';

class ProductScroll extends StatelessWidget {
  ProductScroll({super.key, required this.products});
  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        height: 310,
        child: Row(
          children: [
            ProductItem(product: products[0]),
            ProductItem(product: products[1]),
            ProductItem(product: products[2]),
            ProductItem(product: products[3]),
          ],
        ),
      ),
    );
  }
}
