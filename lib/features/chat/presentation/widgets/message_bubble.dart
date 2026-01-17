import 'package:flutter/material.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/message_entity.dart';

/// MessageBubble - Widget hiển thị một tin nhắn
///
/// Features:
/// - Màu khác nhau cho tin nhắn gửi/nhận
/// - Hiển thị timestamp
/// - Hiển thị read status
/// - Support image messages (optional)
class MessageBubble extends StatelessWidget {
  /// Message entity
  final MessageEntity message;

  /// Có phải tin nhắn của mình không
  final bool isSentByMe;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isSentByMe,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment:
            isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Avatar (chỉ hiển thị cho tin nhắn nhận)
          if (!isSentByMe) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                message.senderName[0].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],

          // Message bubble
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.getMessageBubbleColor(context, isSentByMe),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isSentByMe ? 20 : 4),
                  bottomRight: Radius.circular(isSentByMe ? 4 : 20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sender name (chỉ hiển thị cho tin nhắn nhận trong group chat)
                  if (!isSentByMe) ...[
                    Text(
                      message.senderName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.getMessageTextColor(
                          context,
                          isSentByMe,
                        ).withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],

                  // Message content
                  Text(
                    message.content,
                    style: TextStyle(
                      fontSize: 15,
                      color: AppTheme.getMessageTextColor(context, isSentByMe),
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Timestamp and read status
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateFormatter.formatTime(message.timestamp),
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.getTimestampColor(
                            context,
                            isSentByMe,
                          ),
                        ),
                      ),
                      if (isSentByMe) ...[
                        const SizedBox(width: 4),
                        Icon(
                          message.isRead ? Icons.done_all : Icons.done,
                          size: 14,
                          color:
                              message.isRead
                                  ? Colors.blue
                                  : AppTheme.getTimestampColor(
                                    context,
                                    isSentByMe,
                                  ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Spacing (cho tin nhắn gửi)
          if (isSentByMe) const SizedBox(width: 8),
        ],
      ),
    );
  }
}
