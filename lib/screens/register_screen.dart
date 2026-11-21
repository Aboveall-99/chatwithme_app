import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';



class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final _auth = FirebaseAuth.instance;
  String? username;
  String? email;
  String? password;
  bool showSpinner = false;





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: ModalProgressHUD(
              inAsyncCall: showSpinner,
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
                  Text("Join ChatWithMe today and start connecting with your friends in seconds!",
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
                      onChanged: (value){
                        username = value;
                      },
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
                      onChanged: (value){
                        email = value;
                      },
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
                      obscureText: true,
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
                      onPressed: () async{
                        showSpinner = true;
                        try {
                          final newUser = await _auth.createUserWithEmailAndPassword(
                              email: email!, password: password!);
                          if (newUser != null) {
                            Navigator.pushNamed(context, "/Chat");
                          }
                        }
                        catch(e){
                          print(e);
                        }
                        showSpinner = false;
                      },
                      child: Text("Register",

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
      ),
    );
  }
}
