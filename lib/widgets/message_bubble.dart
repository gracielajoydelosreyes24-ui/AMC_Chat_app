import 'package:flutter/material.dart';
import 'package:chat_ui_lab/models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isUserMessage
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message.isUserMessage
              ? Colors.blue[100]
              : Colors.grey[300], // Slightly darker for better contrast
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(message.text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}