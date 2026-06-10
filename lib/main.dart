import 'package:flutter/material.dart';
import 'package:task/features/products/presentation/view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff283867)),
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
            iconSize: 18,
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            minimumSize: const Size(30, 30),
            maximumSize: const Size(30, 30),
            backgroundColor: const Color(0xff283867),
          ),
        ),
      ),
      home: ProductsScreen(),
    );
  }
}
