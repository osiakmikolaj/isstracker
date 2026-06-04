import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const IssTrackerApp());
}

class IssTrackerApp extends StatelessWidget {
  const IssTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ISS Tracker',
      theme: ThemeData.dark(),
      home: const SplashScreen(),
    );
  }
}