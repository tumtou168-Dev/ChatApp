import 'package:chat_app/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/login_page.dart';

void main() {
  runApp(ChatApp());
}

class ChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(debugShowCheckedModeBanner: false, home: ChatPage());
  }
}
