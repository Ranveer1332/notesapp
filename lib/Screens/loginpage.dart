import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  Future<void> signUp() async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailController.text,
      password: passwordController.text,
    );
  }

  bool isSignIn = false;
  bool obscurePassword = true;
  bool isLoading = false;

  late final TextEditingController usernameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    usernameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
        children: [
          SizedBox(height: 150),
          Center(
            child: Text(
              "WELCOME",
              style: GoogleFonts.lato(
                fontSize: 35,
                color: Color.fromRGBO(212, 175, 55, 1),
                fontWeight: FontWeight(1000),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "In order to sync your notes to the cloud, you have to register/sign in to the app.",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight(500)),
            ),
          ),
          if (!isSignIn)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromRGBO(212, 175, 55, 1),
                      width: 3,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    borderSide: BorderSide(
                      color: Color.fromRGBO(212, 175, 55, 1),
                      width: 2,
                    ),
                  ),
                  labelText: "Username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromRGBO(212, 175, 55, 1),
                    width: 3,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(
                    color: Color.fromRGBO(212, 175, 55, 1),
                    width: 2,
                  ),
                ),
                labelText: "Email Address",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: passwordController,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromRGBO(212, 175, 55, 1),
                    width: 3,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(
                    color: Color.fromRGBO(212, 175, 55, 1),
                    width: 2,
                  ),
                ),
                labelText: "Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.remove_red_eye_outlined),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(212, 175, 55, 1),
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 60),
                  shadowColor: Color.fromRGBO(1, 1, 1, 1),
                  side: BorderSide(color: Color.fromRGBO(1, 1, 1, 0), width: 2),
                  elevation: 5,
                ),
                child: Text("Create My Account"),
              ),
            ),
          ),
          SizedBox(height: 30),
          Row(
            children: [
              Expanded(child: Divider()),
              Text("Or register with"),
              Expanded(child: Divider()),
            ],
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    label: FaIcon(FontAwesomeIcons.google),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(212, 175, 55, 1),
                      foregroundColor: Colors.white,
                      shadowColor: Color.fromRGBO(1, 1, 1, 1),
                      side: BorderSide(
                        color: Color.fromRGBO(1, 1, 1, 0),
                        width: 2,
                      ),
                      elevation: 5,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    label: FaIcon(FontAwesomeIcons.facebook),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(212, 175, 55, 1),
                      foregroundColor: Colors.white,
                      shadowColor: Color.fromRGBO(1, 1, 1, 1),
                      side: BorderSide(
                        color: Color.fromRGBO(1, 1, 1, 0),
                        width: 2,
                      ),
                      elevation: 5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account?"),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Sign in",
                  style: TextStyle(color: Color.fromRGBO(212, 175, 55, 1)),
                ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}
