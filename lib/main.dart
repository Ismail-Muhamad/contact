import 'package:contact/app_colors.dart';
import 'package:contact/ui/screens/home_screen.dart';
import 'package:contact/ui/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contact',
      home: SplashScreen(),color: AppColors.darkBlue,
      routes: {'/home': (_) => const HomeScreen()},
    );
  }
}
