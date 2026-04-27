import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/liveness_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sovereign Ledger',
      theme: ThemeData(
        fontFamily: 'Inter',
      ),
      home: Builder(
        builder: (context) => SplashScreen(
          isFirstEntry: true,
          onDone: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LivenessScreen()),
          ),
        ),
      ),
    );
  }
}
