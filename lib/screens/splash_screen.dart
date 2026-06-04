import 'package:flutter/material.dart';
import '../navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _turns = 0.0; 

  @override
  void initState() {
    super.initState();
    
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _turns = 3.0;
      });
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigation()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedRotation(
          turns: _turns,
          duration: const Duration(milliseconds: 1900),
          curve: Curves.elasticOut, 
          child: const Icon(
            Icons.satellite_alt, 
            color: Colors.blueAccent, 
            size: 80,
          ), 
        ),
      ),
    );
  }
}