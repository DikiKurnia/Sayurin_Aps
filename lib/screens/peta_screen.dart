import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PetaScreen extends StatelessWidget {
  const PetaScreen({super.key});

  static final List<Marker> _penanda = [
    Marker(
      point: LatLng(-6.2000, 106.8167),
      width: 40,
      height: 40,
      child: const Icon(Icons.location_on, color: Color(0xFF0F6E56), size: 36),
    ),
    Marker(
      point: LatLng(-6.2300, 106.8500),
      width: 40,
      height: 40,
      child: const Icon(Icons.location_on, color: Color(0xFFBA7517), size: 36),
    ),
    Marker(
      point: LatLng(-6.1800, 106.7900),
      width: 40,
      height: 40,
      child: const Icon(Icons.location_on, color: Color(0xFF378ADD), size: 36),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pemasok terdekat')),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(-6.2000, 106.8167),
          initialZoom: 12,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.supplier_sayur',
          ),
          MarkerLayer(markers: _penanda),
          const SimpleAttributionWidget(
            source: Text('OpenStreetMap contributors'),
          ),
        ],
      ),
    );
  }
}