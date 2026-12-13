import 'package:flutter/material.dart';
import 'package:gta_tech/screens/login_screen.dart';

//import 'screens/main_navigation_screen.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
