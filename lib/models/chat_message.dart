class ChatMessage {
  final String text;
  final bool isUserMessage;
  final DateTime timestamp; // <--- ADD THIS LINE

  ChatMessage({
    required this.text,
    required this.isUserMessage,
    required this.timestamp, // <--- AND ADD THIS LINE
  });
}
