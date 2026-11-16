import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesapp/Screens/homepage.dart';

import '../Models/note.dart';

class Newnotepage extends StatefulWidget {
  final Note? note;
  Newnotepage({
     this.note,
  });

  @override
  State<Newnotepage> createState() => _NewnotepageState();
}

class _NewnotepageState extends State<Newnotepage> {

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
    text:widget.note?.title??'',
    );

    _contentController = TextEditingController(
      text: widget.note?.content??'',
    );
  }

  late final TextEditingController _titleController;
  late final TextEditingController _contentController ;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              color: Color.fromRGBO(212, 175, 55, 1),
            ),
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios_new),
            ),
          ),
        ),
        centerTitle: false,
        title: Row(
          children: [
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
              child: IconButton(onPressed: () {
                final newNote = Note(
                  id: widget.note?.id??DateTime.now().microsecondsSinceEpoch,
                  title: _titleController.text,
                  content: _contentController.text,
                  createdDate: widget.note?.createdDate??DateTime.now(),
                );
                Navigator.pop(context,newNote);
              }, icon: Icon(Icons.check)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 15),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              fillColor: Colors.white70,
              filled: true,
              border: OutlineInputBorder(borderSide: BorderSide.none),
              hintText: "Title Here",
              hintStyle: TextStyle(fontSize: 25),
            ),
          ),
          Container(
            decoration: BoxDecoration(color: Colors.white70),
            child: Row(
              children: [
                SizedBox(width: 10),
                Text("Tags", style: TextStyle(fontSize: 18)),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.add_circle_outlined),
                  iconSize: 30,
                ),
                SizedBox(width: 120),
                Text("No Tags added"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(3, 0, 3, 0),
            child: Divider(color: Colors.black),
          ),
          Expanded(
            flex: 1,
            child: TextField(
              controller: _contentController,
              expands: true,
              maxLines: null,
              minLines: null,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(15),
                fillColor: Colors.white70,
                filled: true,
                hintText: "Note",
                hintStyle: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
