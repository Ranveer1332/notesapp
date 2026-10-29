

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<String> dropOptions =[
    'Date Modified','Date Created'
  ];
  String dropdownValue = 'Date Modified';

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
              children: <Widget>[
                IconButton(onPressed: (){}, icon: Icon(Icons.arrow_downward)),
                DropdownButton(
                  value: dropdownValue,
                  items: dropOptions.map((e)

                {
                    return DropdownMenuItem(
                        value: e,
                        child: Text(e) );
                  }
                  ).toList(),
                      onChanged: (String? newValue){
                    if(newValue != null){
                      setState(() {

                      });
                    }
                      },
                ),

              ],
            )
          ],
        ),
      ),
    );
  }
}
