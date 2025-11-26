import 'package:flutter/material.dart';
import 'package:task_chat_ui/home_screen.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat, size: 65),
            Text(
              'Welcome to chat app',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=>HomeScreen())
                );
              },
              icon: Icon(Icons.arrow_forward, size: 40, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
