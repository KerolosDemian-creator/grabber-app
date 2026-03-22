import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/counter_product_cubit.dart';
import 'package:grabber/cubit/counter_product_state.dart';
import 'package:grabber/widgets/cart_item.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Cart'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          BlocBuilder<CounterProductCubit, CounterProductState>(
            builder: (context, state) {
              final cubit = context.watch<CounterProductCubit>();
              final products = cubit.getUniqueProducts();
              if (products.isEmpty) {
                return Center(child: Text('Cart is empty'));
              }
              return ListView.separated(
                separatorBuilder: (context, index) => SizedBox(height: 15),
                itemBuilder: (context, index) {
                  final product = products[index];
                  final count = cubit.countItem(product);

                  return Column(
                    children: [CartItem(product: product, count: count)],
                  );
                },
                itemCount: products.length,
              );
            },
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BlocBuilder<CounterProductCubit, CounterProductState>(
              builder: (context, state) {
                final cubit = context.watch<CounterProductCubit>();
                final totalPrice = cubit.totalPrice();
                if (state is CounterProductUpdatedState &&
                    state.products.isNotEmpty) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    height: 60,
                    width: double.infinity,
                    color: Color(0xff3cb433),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: Text('\$${totalPrice.toStringAsFixed(2)}'),
                        ),
                        TextButton(onPressed: () {}, child: Text('Checkout')),
                      ],
                    ),
                  );
                }
                return SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
