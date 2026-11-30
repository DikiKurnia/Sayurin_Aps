import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const SupplierSayurApp());
}

class SupplierSayurApp extends StatelessWidget {
  const SupplierSayurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Supplier Sayur',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F6E56)),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashScreen(),
    );
  }
}