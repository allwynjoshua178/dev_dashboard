import 'package:flutter/material.dart';
import 'package:my_app/screens/welcome_screen.dart';
import 'package:my_app/screens/dashboard_screen.dart';
import 'package:my_app/screens/vaults.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
          surface: const Color(0xFF121212),
        ),
      ),
      home: const WelcomeScreen(),
      routes: {
        '/dashboard': (context) => const DashboardScreen(),
        '/vaults': (context) => const VaultsScreen(),
      },
    );
  }
}
