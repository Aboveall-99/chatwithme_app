

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {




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
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Container(
                      height: 390,
                      child: Lottie.asset("assets/animation/walking.json",
                          fit: BoxFit.cover
                      )
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Welcome to ChatWithMe!",
                      style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900
                      ),
                    ),
                  ),
                  Text("\n Your space to chat, laugh,\n and stay connected anywhere, anytime",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 18
                    ),
                  ),
                  SizedBox(
                    height: 60,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: StyleButton(text: "Sign In", onPressed: (){
                          Navigator.pushNamed(context, "/login");
                        },),
                      ),
                      Expanded(
                          child: StyleButton(text: "Register", onPressed: (){
                            Navigator.pushNamed(context, "/Registration");
                          },)
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ]
      ),
    );
  }
}

class StyleButton extends StatelessWidget {
  const new({
    super.key,
    this.text,
    required this.onPressed
  });

  final String? text;
  final Function onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
        child: TextButton(
            style: TextButton.styleFrom(
              elevation: 6,
              shadowColor: Colors.black.withValues(alpha: 0.6),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(6)
                )
              )
            ),
            onPressed: (){
              onPressed.call();
            },
            child: Container(
              child: Text(text!),
            )
        ),
      ),
    );
  }
}
