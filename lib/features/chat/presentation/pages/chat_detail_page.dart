import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/message_entity.dart';
import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';
import '../widgets/chat_input_field.dart';
import '../widgets/message_bubble.dart';

/// ChatDetailPage - Trang chi tiết chat
///
/// Hiển thị:
/// - Danh sách tin nhắn
/// - Input field để gửi tin nhắn
/// - AppBar với tên người chat
class ChatDetailPage extends StatefulWidget {
  /// ID của chat
  final String chatId;

  /// Tên người chat (hiển thị trên AppBar)
  final String chatName;

  /// ID của user hiện tại (để phân biệt tin nhắn gửi/nhận)
  final String currentUserId;

  const ChatDetailPage({
    super.key,
    required this.chatId,
    required this.chatName,
    required this.currentUserId,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Load messages khi page được mở
    context.read<ChatBloc>().add(LoadMessagesEvent(chatId: widget.chatId));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Gửi tin nhắn
  void _sendMessage() {
    final content = _messageController.text.trim();
    if (content.isEmpty) return;

    // Tạo message entity
    final message = MessageEntity(
      id: const Uuid().v4(),
      chatId: widget.chatId,
      senderId: widget.currentUserId,
      senderName: 'Current User', // `TODO: Get from user profile`
      content: content,
      timestamp: DateTime.now(),
      isRead: false,
      messageType: 'text',
    );

    // Dispatch event
    context.read<ChatBloc>().add(SendMessageEvent(message: message));

    // Clear input
    _messageController.clear();

    // Scroll to bottom
    _scrollToBottom();
  }

  /// Scroll to bottom của message list
  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.chatName),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // `TODO: Show menu (clear chat, block user, etc.)`
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Message List
          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                if (state is ChatLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ChatError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error: ${state.message}',
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            context.read<ChatBloc>().add(
                              LoadMessagesEvent(chatId: widget.chatId),
                            );
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (state is ChatEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 64,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No messages yet',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Send a message to start the conversation',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  );
                }

                // ChatLoaded or ChatSending
                final messages =
                    state is ChatLoaded
                        ? state.messages
                        : state is ChatSending
                        ? state.messages
                        : <MessageEntity>[];

                if (messages.isEmpty) {
                  return const Center(child: Text('No messages'));
                }

                // Scroll to bottom when new messages arrive
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _scrollToBottom();
                });

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final isSentByMe = message.senderId == widget.currentUserId;

                    // Show date separator if needed
                    final showDateSeparator =
                        index == 0 ||
                        !_isSameDay(
                          messages[index - 1].timestamp,
                          message.timestamp,
                        );

                    return Column(
                      children: [
                        if (showDateSeparator)
                          _buildDateSeparator(message.timestamp),
                        MessageBubble(message: message, isSentByMe: isSentByMe),
                      ],
                    );
                  },
                );
              },
            ),
          ),

          // Input Field
          BlocBuilder<ChatBloc, ChatState>(
            builder: (context, state) {
              final isSending = state is ChatSending;

              return ChatInputField(
                controller: _messageController,
                onSend: _sendMessage,
                enabled: !isSending,
              );
            },
          ),
        ],
      ),
    );
  }

  /// Build date separator
  Widget _buildDateSeparator(DateTime date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              DateFormatter.formatSmartDate(date),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const Expanded(child: Divider()),
        ],
      ),
    );
  }

  /// Check if two dates are the same day
  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}
