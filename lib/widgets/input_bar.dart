import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  // This function will be called with the text when the user sends a message.
  final Function(String) onSendMessage;

  const InputBar({super.key, required this.onSendMessage});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    // Check if the text field is not empty before sending.
    if (_controller.text.trim().isNotEmpty) {
      // Call the parent's onSendMessage function with the current text.
      widget.onSendMessage(_controller.text.trim());
      // Clear the text field after sending.
      _controller.clear();
      // Hide the keyboard.
      FocusScope.of(context).unfocus();
    }
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is removed.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Type a message...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0)),
                  ),
                ),
                // This allows sending by pressing 'enter' or 'done' on the keyboard.
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: _sendMessage,
              color: Theme.of(context).primaryColor,
            ),
          ],
        ),
      ),
    );
  }
}