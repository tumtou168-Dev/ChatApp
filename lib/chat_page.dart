import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello Chanto'),
        actions: [
          IconButton(
            onPressed: () {
              print('Icon pressed.');
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(15),
        child: Text(
          'Hi this is your message',
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
        margin: EdgeInsets.all(50),
        decoration: BoxDecoration(
          color: Colors.green[300],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
        ),
      ),
    );
  }
}
