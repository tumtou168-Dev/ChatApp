import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hello Chanto'),
        actions: [
          IconButton(
            onPressed: () => print('Icon pressed.'),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Use Expanded so the list takes up all available space
          Expanded(
            child: ListView(
              
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                _buildMessageBubble("Hi this is your message"),
                _buildMessageBubble("How is the app coming along?"),
              ],
            ),
          ),
          // 2. The Input Area (The bottom bar)
          _buildInputArea(),
        ],
      ),
    );
  }

  // Helper method to keep your code clean
  Widget _buildMessageBubble(String text) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 43, 193, 51),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
          bottomLeft: Radius.circular(25),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),

      child: Row(
        children: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Type a message...",
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.send)),
        ],
      ),
    );
  }
}
