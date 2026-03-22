import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/navbar/navBar_cubit.dart';
import 'package:grabber/screens/main_layout.dart';
import 'package:grabber/screens/splash.dart';

void main() {
  runApp(const grabber());
}

class grabber extends StatelessWidget {
  const grabber({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Splash(),
      routes: {
        'home_page': (context) =>
            BlocProvider(create: (_) => NavbarCubit(), child: MainLayout()),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
