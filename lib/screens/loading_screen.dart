import 'package:chatwithme_app/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';



class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>with TickerProviderStateMixin {

  int time = 3;
  AnimationController? controller;

  @override
  void initState() {
    // TODO: implement initState
    controller = AnimationController(duration: Duration(seconds: 2), vsync: this,upperBound: 1);
    controller?.forward();
    controller?.addListener((){
      setState(() {
        print(controller?.value);
      });
    });
    setNextPage();
    super.initState();
  }





  @override
  void dispose() {
    // TODO: implement dispose
    controller?.dispose();
    super.dispose();
  }

  void setNextPage(){
    Future.delayed(Duration(seconds: 5),(){
      if(mounted){
        Navigator.pushNamed(context, "/welcome");
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(219, 210, 252,controller!.value),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Hero(
                    tag: "logo",
                    child: Container(
                      height: 40,
                      child: Image.asset("images/meetme (no background).png"),
                    )
                ),
                Text("ChatWithMe",
                style: TextStyle(
                  fontSize: controller!.value * 32,
                  fontWeight: FontWeight.bold,
                ),
                ),
              ],
            ),
            SpinKitCircle(
              color: Color.fromRGBO(89, 45, 147, 1),
              size: 65,
            ),
          ],
        ),
      ),
    );
  }
}
