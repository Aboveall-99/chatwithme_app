import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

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
      body: Stack(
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
                        onPressed: ()async{
                          setState(() {
                            showSpinner = true;
                          });
                          try {
                            final user = await _auth.signInWithEmailAndPassword(
                                email: email!.trim(), password: password!);
                            if (user != null) {
                              Navigator.pushNamed(context, "/Chat");
                            }
                            setState(() {
                              showSpinner = false;
                            });
                          }
                          on FirebaseAuthException catch (e) {
                            String errorMessage;

                            switch (e.code) {
                              case 'user-not-found':
                                errorMessage = "No account found with this email.";
                                setState(() {
                                  showSpinner = false;
                                });
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );
                                break;
                              case 'wrong-password':
                              case 'invalid-credential':
                                errorMessage = "Incorrect password. Please try again.";
                                print(errorMessage);
                                setState(() {
                                  showSpinner = false;
                                });
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );
                                break;
                              case 'invalid-email':
                                errorMessage = "The email address is improperly formatted.";
                                setState(() {
                                  showSpinner = false;
                                });
                                print(errorMessage);
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );

                                break;
                              case 'email-already-in-use':
                                errorMessage = "An account already exists with this email.";
                                setState(() {
                                  showSpinner = false;
                                });
                                print(errorMessage);
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );
                                break;
                              case 'weak-password':
                                errorMessage = "Password should be at least 6 characters.";
                                setState(() {
                                  showSpinner = false;
                                });
                                print(errorMessage);
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );
                                break;
                              case 'network-request-failed':
                                errorMessage = "Network error. Please check your internet connection.";
                                setState(() {
                                  showSpinner = false;
                                });
                                print(errorMessage);
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );
                                break;
                              case 'too-many-requests':
                                errorMessage = "Too many failed attempts. Please try again later.";
                                setState(() {
                                  showSpinner = false;
                                });
                                print(errorMessage);
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );
                                break;
                              default:
                                errorMessage = e.message ?? "An unexpected error occurred.";
                                print(errorMessage);
                                showDialog(context: context,
                                    builder: (BuildContext context){
                                      return ErrorCheckDialog(errorMessage: errorMessage);
                                    }
                                );
                            }
                          }
                        },
                        child: Text("Sign In",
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

class ErrorCheckDialog extends StatelessWidget {
  const ErrorCheckDialog({
    super.key,
    required this.errorMessage,
  });

  final String errorMessage;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Sign In Failed"),
      content: Text(errorMessage),
      actions: [
        TextButton(
            onPressed: (){
              Navigator.pop(context);
            },
            child: Text("Ok")
        )
      ],
    );
  }
}
