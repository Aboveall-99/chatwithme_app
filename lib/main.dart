import 'package:chatwithme_app/screens/chat_screen.dart';
import 'package:chatwithme_app/screens/login_screen.dart';
import 'package:chatwithme_app/screens/register_screen.dart';
import 'package:chatwithme_app/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:chatwithme_app/screens/loading_screen.dart';
import 'package:firebase_core/firebase_core.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ChatWithMe());
}


class ChatWithMe extends StatelessWidget {
  const ChatWithMe({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            fontFamily: "MonaSans",
            color: Color.fromRGBO(89, 45, 147, 1)
          ),
        ),
        scaffoldBackgroundColor: Color.fromRGBO(229, 225, 250,1)
        ),
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => LoadingScreen(),
        "/welcome": (context) => WelcomeScreen(),
        "/login": (context) => LoginScreen(),
        "/Registration": (context) => RegisterScreen(),
        "/Chat": (context) => ChatScreen()
      }
    );
  }
}


