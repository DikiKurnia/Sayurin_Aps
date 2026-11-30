import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang aplikasi')),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: Color(0xFFE1F5EE),
              child: Icon(Icons.eco, size: 34, color: Color(0xFF0F6E56)),
            ),
            SizedBox(height: 16),
            Text(
              'Supplier Sayur',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 6),
            Text('Versi 1.0.0'),
            SizedBox(height: 4),
            Text(
              'Aplikasi katalog Supplier sayur untuk warung dan restoran.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24),
            Text(
              'Copyright by Diki Kurnia_24552011082',
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}