import 'package:flutter/material.dart';

import 'screens/login_screen.dart';

void main() {
  runApp(const GtaTechApp());
}

class GtaTechApp extends StatelessWidget {
  const GtaTechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GTA TECH',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1D4ED8)),
      ),
      home: const LoginScreen(),
    );
  }
}
