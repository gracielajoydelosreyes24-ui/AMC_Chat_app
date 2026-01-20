import 'package:flutter/material.dart';
// import 'package:chat_ui_lab/models/chat_message.dart';
// import 'package:chat_ui_lab/widgets/message_bubble.dart';
// import 'package:chat_ui_lab/widgets/input_bar.dart';
import 'screens/chat_screen.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Chat',


      theme: ThemeData(

        scaffoldBackgroundColor: const Color(0xFFF0F4F8),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
      ),


      home: const ChatScreen(),
    );
  }
}
