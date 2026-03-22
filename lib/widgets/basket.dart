import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grabber/cubit/counter_product_cubit.dart';
import 'package:grabber/cubit/counter_product_state.dart';

class Basket extends StatelessWidget {
  const Basket({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: BlocBuilder<CounterProductCubit, CounterProductState>(
        builder: (context, state) {
          if (state is CounterProductUpdatedState &&
              state.products.isNotEmpty) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              height: 60,
              decoration: BoxDecoration(color: Color(0xff3cb433)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SizedBox(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(4),
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Image.asset(state.products[index].image),
                            ),
                          );
                        },
                        itemCount: state.products.length,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      VerticalDivider(thickness: 1, indent: 10, endIndent: 10),
                      Text('View Basket'),
                      Badge(
                        label:
                            context
                                    .read<CounterProductCubit>()
                                    .countTotalItems() >
                                0
                            ? Text(
                                '${context.read<CounterProductCubit>().countTotalItems()}',
                                style: TextStyle(color: Colors.white),
                              )
                            : null,
                        child: SvgPicture.asset(
                          'assets/icons/basket.svg',
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
