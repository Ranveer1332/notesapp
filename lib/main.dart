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
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(fontSize: 40),
        )

      ),
      home: const Homepage(),
    );
  }
}