import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:lottie/lottie.dart';

User? loggedInUser;
final _auth = FirebaseAuth.instance;



class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {


  @override
  void initState() {
    getCurrentUser();
    super.initState();
  }

  final messageController = TextEditingController();
  final _firestore = FirebaseFirestore.instance;


  String? text;
  String? username;

  void getCurrentUser(){
    try{
      final user = _auth.currentUser;
      if(user != null){
        loggedInUser = user;
        print(loggedInUser?.email);
      }
    }
    catch(e){
      print(e);
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Group Chat",
          style: TextStyle(
            fontSize: 28,
            color: Color.fromRGBO(100, 83, 159,0.8)
          ),
          ),
          SizedBox(
            width: 28,
            child: TextButton(
                onPressed: () async{
                  await _auth.signOut();
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.logout,
                  size: 25,
                )
            ),
          )
        ],
      ),
      ),
      body:
      SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
                child: Lottie.asset("assets/animation/Background Full Screen-Train.json",
                fit: BoxFit.cover
                )
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Streams(firestore: _firestore)),
                Column(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 0.8,
                      color: Colors.black.withValues(alpha: 0.3),
                    ),
                    SizedBox(
                      height: 17,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextField(
                              controller: messageController,
                              onChanged: (value){
                                text = value;
                              },
                              decoration: InputDecoration(
                                  hintText: "Enter Text.....",
                                  fillColor: Colors.black.withValues(alpha: 0.2),
                                  filled: true,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(width: 0.5),
                                      borderRadius: BorderRadius.all(Radius.circular(28))
                                  )
                              ),
                            ),
                          ),
                        ),
                        TextButton(
                            onPressed: (){
                              messageController.clear();
                              _firestore.collection("messages").add({
                                "text":text,
                                "sender": loggedInUser?.email,
                                "timestamp":FieldValue.serverTimestamp()
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.2),
                                  border: Border.all(
                                      width: 0.5,
                                      color: Colors.black.withValues(alpha: 0.2)
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(30))
                              ),
                              padding: EdgeInsets.all(6),
                              child: Icon(
                                Icons.send_rounded,
                                size: 40,
                              ),
                            )
                        )
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        )
      ),
    );
  }
}

class Streams extends StatelessWidget {
  const Streams({
    super.key,
    required this._firestore,
  });

  final FirebaseFirestore _firestore;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(stream: _firestore.collection("messages").orderBy("timestamp").snapshots(), builder: (context,snapshots){
      if(snapshots.hasData){
        final messages = snapshots.data?.docs.reversed;
        List<MessageBubble> messageWidgets = [];

        for(var message in messages!){
          final messageData = message.data();
          final messageText = messageData["text"] ?? "";
          final messageSender = messageData["sender"] ?? "";

          final currentUser = loggedInUser?.email;

          final messageWidget = MessageBubble(text: messageText, sender: messageSender, isMe: currentUser == messageSender);
          messageWidgets.add(messageWidget);
        }
        return ListView(
          reverse: true,
          children: messageWidgets,
        );
      }
      return Center(
        child: SpinKitCircle(
          size: 55,
          color: Color.fromRGBO(89, 45, 147, 1),
        ),
      );
    });
  }
}

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.text, required this.sender, required this.isMe});

  final String text;
  final String sender;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: isMe? CrossAxisAlignment.end: CrossAxisAlignment.start,
        children: [
          Text(sender,
          style: TextStyle(
            fontSize: 10,
            color:Colors.black.withValues(alpha: 0.4)
          ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isMe? Color.fromRGBO(100, 83, 159 ,0.75):Colors.white,
              border: Border.all(
                width: 0.5,
                color: Colors.black.withValues(alpha: 0.2)
              ),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(0),
                topLeft: Radius.circular(25),
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25)
              )
            ),
            child: Text(text,
            textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black
              ),
            ),
          ),
        ],
      ),
    );
  }
}

