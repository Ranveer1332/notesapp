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
      appBar: AppBar(
        centerTitle: false,
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  color: Color.fromRGBO(212, 175, 55, 1),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.arrow_back_ios_new),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "NEW NOTE",
                style: GoogleFonts.lato(
                  color: Color.fromRGBO(212, 175, 55, 1),
                  fontSize: 35,
                  fontWeight: FontWeight(1000),
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                color: Color.fromRGBO(212, 175, 55, 1),
              ),
              child: IconButton(onPressed: () {}, icon: Icon(Icons.menu_book)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                color: Color.fromRGBO(212, 175, 55, 1),
              ),
              child: IconButton(onPressed: () {}, icon: Icon(Icons.check)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 15,),
          TextField(decoration: InputDecoration(
            fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(borderSide: BorderSide.none),
              hintText: "Title Here",hintStyle: TextStyle(fontSize: 25)
          )
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text("Tags",style: TextStyle(fontSize: 18),),
                IconButton(onPressed: (){}, icon: Icon(Icons.add_circle_outlined),iconSize: 30,),
                SizedBox(width: 120,),
                Text("No Tags added"),
              ],
            ),
          )
        ],
      ),

    );
  }
}
