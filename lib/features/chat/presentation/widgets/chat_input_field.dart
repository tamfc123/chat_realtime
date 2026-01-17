import 'package:flutter/material.dart';

/// ChatInputField - Widget input field để gửi tin nhắn
///
/// Features:
/// - Text field với rounded corners
/// - Send button
/// - Disable khi đang gửi message
/// - Auto-focus (optional)
class ChatInputField extends StatelessWidget {
  /// Text controller
  final TextEditingController controller;

  /// Callback khi nhấn send
  final VoidCallback onSend;

  /// Có enable không (disable khi đang gửi)
  final bool enabled;

  const ChatInputField({
    super.key,
    required this.controller,
    required this.onSend,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Attach button (optional - for images/files)
            IconButton(
              icon: const Icon(Icons.attach_file),
              onPressed:
                  enabled
                      ? () {
                        // `TODO: Implement attach file`
                      }
                      : null,
              color: Theme.of(context).colorScheme.primary,
            ),

            // Text field
            Expanded(
              child: TextField(
                controller: controller,
                enabled: enabled,
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor:
                      Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[800]
                          : Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: enabled ? (_) => onSend() : null,
              ),
            ),

            const SizedBox(width: 8),

            // Send button
            CircleAvatar(
              backgroundColor:
                  enabled ? Theme.of(context).colorScheme.primary : Colors.grey,
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white),
                onPressed: enabled ? onSend : null,
                padding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
