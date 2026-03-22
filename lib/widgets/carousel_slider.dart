import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CarouseSlider extends StatelessWidget {
   CarouseSlider({super.key});
  List<String> banners = [
    'assets/banners/Slider 1.png',
    'assets/banners/Slider 2.png',
    'assets/banners/Slider 3.png',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.1),
            blurRadius: 15,
            spreadRadius: 1,
            offset: Offset(0, -6),
          ),
        ],
      ),
      child: CarouselSlider.builder(
        itemCount: banners.length,
        itemBuilder: (context, int index, int pageViewIndex) =>
            Image.asset(banners[index]),
        options: CarouselOptions(
          height: 250,
          viewportFraction: .8,
          enableInfiniteScroll: true,
          autoPlay: true,
          autoPlayInterval: Duration(seconds: 3),
          autoPlayCurve: Curves.fastOutSlowIn,
          enlargeCenterPage: true,
          enlargeFactor: 0.3,
        ),
      ),
    );
  }
}
