import 'package:flutter/material.dart';
import 'about_screen.dart';
import 'peta_screen.dart';

class SayurItem {
  final String nama;
  final String satuan;
  final String harga;
  final IconData ikon;
  final Color warnaLatar;
  final Color warnaIkon;

  const SayurItem({
    required this.nama,
    required this.satuan,
    required this.harga,
    required this.ikon,
    required this.warnaLatar,
    required this.warnaIkon,
  });
}

const List<SayurItem> daftarSayur = [
  SayurItem(
    nama: 'Kentang',
    satuan: 'Per kilo',
    harga: 'Rp10rb',
    ikon: Icons.grain,
    warnaLatar: Color(0xFFFAEEDA),
    warnaIkon: Color(0xFF854F0B),
  ),
  SayurItem(
    nama: 'Bayam',
    satuan: 'Per kilo',
    harga: 'Rp8rb',
    ikon: Icons.eco,
    warnaLatar: Color(0xFFEAF3DE),
    warnaIkon: Color(0xFF3B6D11),
  ),
  SayurItem(
    nama: 'Tomat',
    satuan: 'Per kilo',
    harga: 'Rp10rb',
    ikon: Icons.circle,
    warnaLatar: Color(0xFFFAECE7),
    warnaIkon: Color(0xFF993C1D),
  ),
  SayurItem(
    nama: 'Wortel',
    satuan: 'Per kilo',
    harga: 'Rp8rb',
    ikon: Icons.spa,
    warnaLatar: Color(0xFFFAEEDA),
    warnaIkon: Color(0xFF854F0B),
  ),
  SayurItem(
    nama: 'Sawi',
    satuan: 'Per ikat',
    harga: 'Rp6rb',
    ikon: Icons.grass,
    warnaLatar: Color(0xFFE1F5EE),
    warnaIkon: Color(0xFF0F6E56),
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const SayurListPage(),
      const PetaScreen(),
      const AboutScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list_alt), label: 'Sayur'),
          NavigationDestination(icon: Icon(Icons.map_outlined), label: 'Peta'),
          NavigationDestination(icon: Icon(Icons.info_outline), label: 'About'),
        ],
      ),
    );
  }
}

class SayurListPage extends StatelessWidget {
  const SayurListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar sayur')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftarSayur.length,
        itemBuilder: (context, index) {
          final item = daftarSayur[index];
          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: Colors.grey.shade300),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: item.warnaLatar,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.ikon, color: item.warnaIkon, size: 20),
              ),
              title: Text(
                item.nama,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(item.satuan),
              trailing: Text(
                item.harga,
                style: const TextStyle(
                  color: Color(0xFF0F6E56),
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.nama} dipilih')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
