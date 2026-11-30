import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0F6E56),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: Color(0xFFE1F5EE),
              child: Icon(Icons.eco, size: 40, color: Color(0xFF0F6E56)),
            ),
            SizedBox(height: 16),
            Text(
              'SAYUR_IN',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Color(0xFFE1F5EE),
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Supplier Sayur segar langsung ke usahamu',
              
              style: TextStyle(fontSize: 13, color: Color(0xFF9FE1CB)),
            ),
          ],
        ),
      ),
    );
  }
}
