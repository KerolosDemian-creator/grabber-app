import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grabber/models/product_model.dart';
import 'package:grabber/widgets/basket.dart';
import 'package:grabber/widgets/carousel_slider.dart';
import 'package:grabber/widgets/category_scroll.dart';
import 'package:grabber/widgets/product_scroll.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final List<ProductModel> products = [
    ProductModel(
      name: 'Banana',
      image: 'assets/products/banana.png',
      rating: 4.8,
      price: 3.99,

      id: 'P1',
    ),
    ProductModel(
      name: 'Pepper',
      image: 'assets/products/pepper.png',
      rating: 4.3,
      price: 2.99,

      id: 'P2',
    ),
    ProductModel(
      name: 'Orange',
      image: 'assets/products/orange.png',
      rating: 4.5,
      price: 3.99,

      id: 'P3',
    ),
    ProductModel(
      name: 'Lemon',
      image: 'assets/products/lemon.png',
      rating: 4.8,
      price: 2.45,

      id: 'P4',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: Container(
            padding: EdgeInsets.all(15),
            child: SvgPicture.asset('assets/icons/bycle.svg'),
          ),
          title: Row(
            children: [
              Text('61 Hopper street..'),
              SvgPicture.asset('assets/icons/arrow.svg'),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: SvgPicture.asset('assets/icons/basket.svg'),
            ),
          ],
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Stack(
            children: [
              Column(
                children: [
                  SizedBox(height: 30),

                  CarouseSlider(),
                  CategoryScroll(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Fruits'),
                        TextButton(onPressed: () {}, child: Text('See all')),
                      ],
                    ),
                  ),
                  ProductScroll(products: products),
                ],
              ),
              Basket(),
            ],
          ),
        ),
      ),
    );
  }
}
