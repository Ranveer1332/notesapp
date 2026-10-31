import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Newnotepage extends StatefulWidget {
  const Newnotepage({super.key});

  @override
  State<Newnotepage> createState() => _NewnotepageState();
}

class _NewnotepageState extends State<Newnotepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBar(
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios_new))
        ],
        title: Text(
          "NEW NOTE",
          style: GoogleFonts.lato(color: Color.fromRGBO(212, 175, 55, 1),fontSize: 35,fontWeight: FontWeight(1000)),
        ),
      ),
    );
  }
}
