import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grabber/cubit/counter_product_cubit.dart';
import 'package:grabber/models/product_model.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
   
    required this.product,
    required this.count,
  });

    final ProductModel product;
    final int count;


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 15,
            spreadRadius: 1,
            offset: Offset(2, 0),
          ),
        ],
      ),
      width: double.infinity,
      height: 100,
      child: Row(
        spacing: 20,
        children: [
          SizedBox(width: 100, child: Image.asset(product.image, fit: BoxFit.cover)),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [Text(product.name), Text('${product.price}')],
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IntrinsicWidth(
              child: Container(
                height: 50,
                width: 110,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey,
                      blurRadius: 15,
                      spreadRadius: 1,
                      offset: Offset(2, 0),
                    ),
                  ],
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<CounterProductCubit>().removeProduct(product);
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/trash-2.svg',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Text('$count'),
                    IconButton(
                      onPressed: () {
                        context.read<CounterProductCubit>().addProduct(product);
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/addIcon.svg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
