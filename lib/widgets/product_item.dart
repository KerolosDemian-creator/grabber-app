import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grabber/cubit/counter_product_cubit.dart';
import 'package:grabber/models/product_model.dart';

class ProductItem extends StatelessWidget {
  ProductItem({super.key, required this.product});

  final ProductModel product;


@override
Widget build(BuildContext context) {
  final cubit = context.watch<CounterProductCubit>();
  final count = cubit.countItem(product);
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Stack(
          children: [
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Image.asset(product.image),
            ),
           count == 0
                ? Positioned(
                    left: 60,
                    top: 70,
                    child: IconButton(
                      onPressed: () {
                       context.read<CounterProductCubit>().addProduct(product);
                       
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/Add.svg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                : Positioned(
                    left: 60,
                    top: 110,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.7),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Row(
                        spacing: 3,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              context.read<CounterProductCubit>().removeProduct(product);
                            },
                            icon: SvgPicture.asset(
                              'assets/icons/trash-2.svg',
                              width: 20,
                              height: 20,
                            ),
                          ),
                          Text('$count'),
                          IconButton(
                            onPressed: () {
                             context.read<CounterProductCubit>().addProduct(product);
                            },
                            icon: Container(
                              width: 20,
                              height: 20,
                              child: SvgPicture.asset(
                                'assets/icons/addIcon.svg',
                                fit: BoxFit.contain,

                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name),
            Row(
              spacing: 5,
              children: [
                SvgPicture.asset('assets/icons/star.svg'),
                Text('${product.rating} (278)'),
              ],
            ),
            Text('\$${product.price}'),
          ],
        ),
      ],
    ),
  );
}
}