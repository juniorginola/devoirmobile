// main.dart
import 'package:devoirmobile/pages/accueil.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.white),
      color: Color(0xFFD9D2C8),
      debugShowCheckedModeBanner: false,
      title: 'dev',
      home: const Accueil(title: 'Dev'),
    );
  }
}
