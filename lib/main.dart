import 'package:flutter/material.dart';
import 'package:notesapp/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clarity',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFD4AF37), // Your gold color accent
        primary: const Color(0xFFD4AF37),
        surface: const Color(0xFF3B3B3B),   // Your dark background gray
        ),


      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.bold), // Your app bar title style
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),    // Your note card title style
        bodyMedium: TextStyle(fontSize: 14),                                 // Note content
      ),
      ),
      home: const Homepage(),
    );
  }
}