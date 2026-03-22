import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/counter_product_cubit.dart';
import 'package:grabber/cubit/navbar/navBar_cubit.dart';
import 'package:grabber/cubit/navbar/navBar_states.dart';
import 'package:grabber/screens/cart.dart';
import 'package:grabber/screens/home.dart';
import 'package:grabber/screens/profile.dart';

class MainLayout extends StatelessWidget {
  MainLayout({super.key});
  final pages = [
    BlocProvider(create: (context) => CounterProductCubit(), child: Home()),
    BlocProvider(create: (context) => CounterProductCubit(), child: Cart()),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavbarCubit, NavbarStates>(
      builder: (context, state) {
        int currentIndex = 0;
        if (state is NavbarInitialState) {
          currentIndex = state.index;
        } else if (state is NavbarChangeState) {
          currentIndex = state.index;
        }
        return Scaffold(
          body: pages[currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: currentIndex,
            selectedItemColor: Color(0xff3cb433),
            unselectedItemColor: Colors.grey,
            onTap: (index) {
              context.read<NavbarCubit>().changeIndex(index);
            },
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
