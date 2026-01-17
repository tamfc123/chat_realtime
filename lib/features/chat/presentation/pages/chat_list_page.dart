import 'package:flutter/material.dart';

/// ChatListPage - Trang danh sách các cuộc hội thoại
///
/// `TODO: Implement full chat list with:
/// - List of chats
/// - Last message preview
/// - Unread count badge
/// - Search functionality
///
/// For now, this is a placeholder
class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // `TODO: Implement search`
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 100,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Chat List',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            const Text(
              'This feature will be implemented in Phase 7',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // `TODO: Navigate to new chat`
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
