import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const SajiraApp());
}

class SajiraApp extends StatelessWidget {
  const SajiraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sajira',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}