import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';

class ChatScreen extends StatefulWidget {
  // Add const constructor
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = [];
  final ScrollController scrollController = ScrollController();

  void addMessage(String text, bool isUser) {
    setState(() {
      // This part will now work correctly after you fix chat_message.dart
      messages.add(ChatMessage(
        text: text,
        isUserMessage: isUser,
        timestamp: DateTime.now(),
      ));
    });
    scrollToBottom();
  }

  void scrollToBottom() {
    // Using addPostFrameCallback is good, but for newly added items,
    // a slight delay ensures the UI has built the new item first.
    Future.delayed(const Duration(milliseconds: 50), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void handleSend(String text) {
    addMessage(text, true);  // User message

    // Fake AI
    Future.delayed(const Duration(milliseconds: 800), () {
      addMessage('AI: Thanks "$text"! 👋', false);
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // This ListView logic can be simplified slightly.
    final reversedMessages = messages.reversed.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Chat UI ✅')),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(child: Text('Send message to start!'))
                : ListView.builder(
              controller: scrollController,
              itemCount: reversedMessages.length,
              itemBuilder: (context, index) {
                return MessageBubble(
                  message: reversedMessages[index],
                );
              },
            ),
          ),
          InputBar(onSendMessage: handleSend),
        ],
      ),
    );
  }
}