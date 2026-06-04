import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CrewScreen extends StatefulWidget {
  const CrewScreen({super.key});

  @override
  State<CrewScreen> createState() => _CrewScreenState();
}

class _CrewScreenState extends State<CrewScreen> {
  List<dynamic> _crew = [];
  int _crewNumber = 0;
  bool _isLoading = true;
  bool _isGrid = false;

  @override
  void initState() {
    super.initState();
    _fetchCrew();
  }

  Future<void> _fetchCrew() async {
    try {
      final response = await http.get(Uri.parse('http://api.open-notify.org/astros.json'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _crew = data['people'];
          _crewNumber = data['number'];
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('CrewScreen error: $e');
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
      appBar: AppBar(
        title: const Text('Załoga w kosmosie'),
        actions: [
          IconButton(
            icon: Icon(_isGrid ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                _isGrid = !_isGrid;
              });
            },
          )
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _isGrid
              ? GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                  itemCount: _crewNumber,
                  itemBuilder: (context, index) => Card(
                    color: Colors.lightBlue,
                    child: Center(child: Text(_crew[index]['name'], textAlign: TextAlign.center)),
                  ),
                )
              : ListView.builder(
                  itemCount: _crewNumber,
                  itemBuilder: (context, index) => ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(_crew[index]['name']),
                    subtitle: Text('Statek: ${_crew[index]['craft']}'),
                  ),
                ),
    );
  }
}