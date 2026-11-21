import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _auth = FirebaseAuth.instance;
  String? username;
  String? email;
  String? password;
  bool showSpinner = false;






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Hero(tag: "logo",
                      child: Container(
                        height: 200,
                        child: Image.asset("images/meetme.png"),
                      )
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Text(" Sign in to pick up right where you left off.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 18
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Text("Username",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    onChanged: (value){},
                    decoration: InputDecoration(
                        hintText: "Enter a username.....",
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                            borderSide: BorderSide(width: 1,)
                        )
                    ),
                  ),
                ),
                Text("Email",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    onChanged: (value){},
                    decoration: InputDecoration(
                        hintText: "Enter your email.....",
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                            borderSide: BorderSide(width: 1,)
                        )
                    ),
                  ),
                ),
                Text("Password",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    onChanged: (value){
                      password = value;
                    },
                    decoration: InputDecoration(
                        hintText: "Enter your password.....",
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                            borderSide: BorderSide(width: 1,)
                        )
                    ),
                  ),
                ),
                SizedBox(
                  height: 38,
                ),
                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: TextButton(
                    style: TextButton.styleFrom(
                        elevation: 6,
                        shadowColor: Colors.black.withValues(alpha: 0.6),
                        backgroundColor: Color.fromRGBO(67, 39, 118, 1),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(
                                Radius.circular(6)
                            )
                        )
                    ),
                    onPressed: (){},
                    child: Text("Log In",

                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white
                      ),),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
