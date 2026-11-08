import 'package:flutter/material.dart';
import 'package:notesapp/Screens/homepage.dart';
import 'package:notesapp/Screens/loginpage.dart';
import 'package:notesapp/Screens/newnotepage.dart';
import 'Models/note.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clarity Hub',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: .fromSeed(seedColor: Colors.orange),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(fontSize: 40),
        )

      ),
      home: const Homepage(),
    );
  }
}