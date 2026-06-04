import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TelemetryScreen extends StatefulWidget {
  const TelemetryScreen({super.key});

  @override
  State<TelemetryScreen> createState() => _TelemetryScreenState();
}

class _TelemetryScreenState extends State<TelemetryScreen> {
  String _velocity = "Brak danych";
  String _altitude = "Brak danych";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchTelemetry();
  }

  Future<void> _fetchTelemetry() async {
    try {
      final response = await http.get(Uri.parse('https://api.wheretheiss.at/v1/satellites/25544'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _velocity = "${data['velocity'].toStringAsFixed(0)} km/h";
          _altitude = "${data['altitude'].toStringAsFixed(0)} km";
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('TelemetryScreen error: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Telemetria ISS')),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : Center(                                         
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.speed, size: 80, color: Colors.greenAccent),
                  const SizedBox(height: 20),
                  Text('Prędkość: $_velocity', style: const TextStyle(fontSize: 24)),
                  const SizedBox(height: 20),
                  const Icon(Icons.height, size: 80, color: Colors.orangeAccent),
                  const SizedBox(height: 20),
                  Text('Wysokość: $_altitude', style: const TextStyle(fontSize: 24)),
                ],
              ),
            ),
    );
  }
}