import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onTap: (){},
          child: Text("CLARITY HUB",
            style: GoogleFonts.lato(fontSize:30 ,fontWeight: FontWeight(1000),color: Color.fromRGBO(212, 175, 55, 1)),
          ),
        )
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            TextField(decoration: InputDecoration(
              labelText: "Search Notes",
              prefixIcon: Icon(Icons.search_sharp),
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)
              ),
              )
            ),
            ),
            Row(
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.arrow_downward)),
                Text("Date Modified",style: TextStyle(fontSize:17),),
                
              ],
            )
          ],
        ),
      ),
    );
  }
}
