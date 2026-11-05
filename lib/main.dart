import 'package:flutter/material.dart';
import 'package:notesapp/homepage.dart';
import 'package:notesapp/loginpage.dart';
import 'package:notesapp/newnotepage.dart';
import 'note.dart';

void main() {
  var note1 =Note(title: "Flutter",id: 1,content: "Notes App",createdDate: DateTime(2026));
  print(note1.title);
  runApp(const MyApp(
  ));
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