import 'package:flutter/material.dart';
import 'package:task_chat_ui/custom_scrollview.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Row(
          spacing: 10,
          children: [
            CircleAvatar(
              backgroundColor: Colors.blue,
              radius: 20,
              child: CircleAvatar(
                radius: 17,
                backgroundImage: NetworkImage(
                  'https://img.freepik.com/free-photo/portrait-man-laughing_23-2148859448.jpg?semt=ais_hybrid&w=740&q=80',
                ),
              ),
            ),
            Text(
              'Chats',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
          ],
        ),
        actions: [
          Icon(Icons.camera_alt),
          const SizedBox(width: 10),
          Icon(Icons.note_alt_outlined),
          const SizedBox(width: 10),
        ],
      ),
      body: CustomScrollview(),
    );
  }
}


