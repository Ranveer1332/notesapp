import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesapp/Screens/newnotepage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

import '../Models/note.dart';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<String> dropOptions = ['Date Modified', 'Date Created'];
  late String dropdownValue = dropOptions.first;
  List<Note> notes = [];

  Future<void> saveNote() async {
    final pref = await SharedPreferences.getInstance();

    List<Map<String, dynamic>> tempBox = [];
    for (int i = 0; i < notes.length; i++) {
      tempBox.add(notes[i].toJson());
    }
    final jsonData = jsonEncode(tempBox);

    await pref.setString('notes', jsonData);
  }

  Future<void> loadNotes() async {
    final pref = await SharedPreferences.getInstance();
    List<Note> loadedNotes = [];

    final data = pref.getString('notes');

    if (data != null) {
      final decodedData = jsonDecode(data);

      for (int i = 0; i < decodedData.length; i++) {
        loadedNotes.add(Note.fromJson(decodedData[i]));
      }
      setState(() {
        notes = loadedNotes;
      });
    } else {
      return;
    }
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 12, 0),
            child: Container(
              decoration: BoxDecoration(
                color: Color.fromRGBO(59, 59, 59, 1),
                borderRadius: BorderRadius.all(Radius.circular(7)),
              ),
              child: IconButton(
                onPressed: () {
                  final user = FirebaseAuth.instance.currentUser;
                  final displayName = user?.displayName;
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(
                        (displayName != null && displayName.isNotEmpty)
                            ? displayName
                            : 'Account',
                      ),
                      content: Text(user?.email ?? 'Not signed in'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                        TextButton(
                          onPressed: () async {
                            Navigator.pop(context);
                            if (!kIsWeb) {
                              await GoogleSignIn.instance.signOut();
                            }
                            await FirebaseAuth.instance.signOut();
                          },
                          child: const Text('Sign out'),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icon(
                  Icons.person,
                  color: Color.fromRGBO(212, 175, 55, 1),
                  size: 30,
                ),
              ),
            ),
          ),
        ],
        title: GestureDetector(
          onTap: () {},
          child: Text(
            "CLARITY HUB",
            style: GoogleFonts.lato(
              color: Color.fromRGBO(212, 175, 55, 1),
              fontSize: 30,
              fontWeight: FontWeight(1000),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: notes.isNotEmpty
            ? Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Search Notes",
                      prefixIcon: Icon(Icons.search_sharp),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(1)),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(1, 1, 1, 1),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(1, 1, 1, 1),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.arrow_downward),
                          ),
                          DropdownButton(
                            value: dropdownValue,
                            items: dropOptions.map((e) {
                              return DropdownMenuItem(value: e, child: Text(e));
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  dropdownValue = newValue;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.sort_sharp),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                      ),
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () async {
                            final updatedNote = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Newnotepage(note: notes[index]),
                              ),
                            );
                            if (updatedNote != null) {
                              setState(() {
                                notes[index] = updatedNote;
                              });
                              await saveNote();
                            }
                          },
                          child: Container(
                            margin: EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Color.fromRGBO(212, 175, 55, 1),
                                width: 3,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  notes[index].title,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Row(children: [Text(notes[index].content)]),
                                Spacer(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        notes[index].createdDate
                                            .toString()
                                            .split(' ')[0],
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () async {
                                        setState(() {
                                          notes.removeAt(index);
                                        });
                                        await saveNote();
                                      },
                                      icon: Icon(Icons.delete),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/pngtree-yellow-magnifying-glass-chalk-line-art-png-image_10123161.png',
                    ),
                    Text(
                      "You have no Note Yet",
                      style: TextStyle(
                        fontWeight: FontWeight(1000),
                        fontSize: 17,
                      ),
                    ),
                    Text(
                      "Start Creating by Pressing + Button",
                      style: TextStyle(
                        fontWeight: FontWeight(1000),
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton.large(
        backgroundColor: Color.fromRGBO(212, 175, 55, 1),
        onPressed: () async {
          final Note? newNote = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Newnotepage()),
          );
          if (newNote != null) {
            setState(() {
              notes.add(newNote);
              saveNote();
            });
          }
        },
        child: Icon(
          Icons.add,
          size: 40,
          color: Color.fromRGBO(255, 255, 255, 1),
        ),
      ),
    );
  }
}
