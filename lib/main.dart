import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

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
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Sajira'),
        ),
        body: const Center(
          child: Text(
            'Tema & Font Sajira Berhasil Terpasang!',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}