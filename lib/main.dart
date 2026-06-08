import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const NandyApp());
}

class NandyApp extends StatelessWidget {
  const NandyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nandy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6B6BFF)),
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
      ),
      home: const LoginScreen(),
    );
  }
}