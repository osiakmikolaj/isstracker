import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  double? _lat;
  double? _lng;

  @override
  void initState() {
    super.initState();
    _fetchIssLocation();
  }

  Future<void> _fetchIssLocation() async {
    try {
      final response = await http.get(Uri.parse('https://api.wheretheiss.at/v1/satellites/25544'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _lat = data['latitude'];
          _lng = data['longitude'];
        });
      }
    } catch (e) {
      debugPrint('MapScreen error $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lokalizacja ISS')),
      body: _lat == null || _lng == null
          ? const Center(child: CircularProgressIndicator())
          : FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(_lat!, _lng!),
                initialZoom: 3.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.app',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: LatLng(_lat!, _lng!),
                      width: 40.0,
                      height: 40.0,
                      child: const Icon(Icons.satellite_alt, color: Colors.red, size: 40),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}