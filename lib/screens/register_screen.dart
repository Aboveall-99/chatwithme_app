import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:lottie/lottie.dart';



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

  Widget spinner(){
    if(showSpinner == true){
      return SpinKitCircle(
        size: 55,
        color: Color.fromRGBO(89, 45, 147, 1),
      );
    }
    else{
      return SizedBox(
        height: 40,
      );
    }
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Stack(
        children: [
          Positioned.fill(
              child:Lottie.asset("assets/animation/Background Full Screen-Train.json",
                  fit: BoxFit.cover
              )
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        height: 200,
                        child: Lottie.asset("assets/animation/Login.json",
                            height: 200,
                            width: 200,
                            fit: BoxFit.contain
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Text("Join ChatWithMe! today and start connecting with your friends in seconds!",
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
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 5),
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
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 5),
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
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 5),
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
                    spinner(),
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
                          setState(() {
                            showSpinner = true;
                          });
                          try {
                            final newUser = await _auth.createUserWithEmailAndPassword(
                                email: email!, password: password!);
                            if (newUser != null) {
                              Navigator.pushNamed(context, "/Chat");
                            }
                            setState(() {
                              showSpinner = false;
                            });
                          }
                          catch(e){
                            print(e);
                          }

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
        ]
      ),
    );
  }
}
