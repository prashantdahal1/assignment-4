import 'package:flutter/material.dart';
import 'views/dashboard_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  static const Color courseraBlue = Color(0xFF2A73CC);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 4 - Dashboard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: courseraBlue),
        primaryColor: courseraBlue,
        appBarTheme: const AppBarTheme(
          backgroundColor: courseraBlue,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: courseraBlue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          ),
        ),
        useMaterial3: true,
      ),
      home: const DashboardView(),
    );
  }
}
