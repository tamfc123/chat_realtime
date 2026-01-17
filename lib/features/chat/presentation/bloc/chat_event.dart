import 'package:equatable/equatable.dart';
import '../../domain/entities/message_entity.dart';

/// ChatEvent - Base class cho tất cả Chat Events
///
/// Events represent user actions hoặc system events
/// Bloc sẽ lắng nghe events và emit states tương ứng
///
/// Sử dụng Equatable để so sánh events
abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

/// LoadMessagesEvent - Load tin nhắn của một chat
///
/// Trigger khi:
/// - User mở chat detail page
/// - User pull-to-refresh
///
/// Example:
/// ```dart
/// chatBloc.add(LoadMessagesEvent(chatId: 'chat123'));
/// ```
class LoadMessagesEvent extends ChatEvent {
  /// ID của chat cần load messages
  final String chatId;

  const LoadMessagesEvent({required this.chatId});

  @override
  List<Object?> get props => [chatId];

  @override
  String toString() => 'LoadMessagesEvent(chatId: $chatId)';
}

/// SendMessageEvent - Gửi tin nhắn mới
///
/// Trigger khi:
/// - User nhấn nút gửi tin nhắn
///
/// Example:
/// ```dart
/// chatBloc.add(SendMessageEvent(message: messageEntity));
/// ```
class SendMessageEvent extends ChatEvent {
  /// Message entity cần gửi
  final MessageEntity message;

  const SendMessageEvent({required this.message});

  @override
  List<Object?> get props => [message];

  @override
  String toString() => 'SendMessageEvent(message: ${message.id})';
}

/// MarkAsReadEvent - Đánh dấu tin nhắn đã đọc
///
/// Trigger khi:
/// - User xem tin nhắn
/// - User scroll qua tin nhắn
///
/// Example:
/// ```dart
/// chatBloc.add(MarkAsReadEvent(messageId: 'msg123'));
/// ```
class MarkAsReadEvent extends ChatEvent {
  /// ID của message cần đánh dấu đã đọc
  final String messageId;

  const MarkAsReadEvent({required this.messageId});

  @override
  List<Object?> get props => [messageId];

  @override
  String toString() => 'MarkAsReadEvent(messageId: $messageId)';
}

/// DeleteMessageEvent - Xóa tin nhắn (Optional)
///
/// Trigger khi:
/// - User long-press message và chọn delete
///
/// Example:
/// ```dart
/// chatBloc.add(DeleteMessageEvent(messageId: 'msg123'));
/// ```
class DeleteMessageEvent extends ChatEvent {
  /// ID của message cần xóa
  final String messageId;

  const DeleteMessageEvent({required this.messageId});

  @override
  List<Object?> get props => [messageId];

  @override
  String toString() => 'DeleteMessageEvent(messageId: $messageId)';
}

/// UpdateMessageEvent - Cập nhật tin nhắn (Optional - cho edit message)
///
/// Trigger khi:
/// - User edit tin nhắn đã gửi
///
/// Example:
/// ```dart
/// chatBloc.add(UpdateMessageEvent(message: updatedMessage));
/// ```
class UpdateMessageEvent extends ChatEvent {
  /// Message entity đã được cập nhật
  final MessageEntity message;

  const UpdateMessageEvent({required this.message});

  @override
  List<Object?> get props => [message];

  @override
  String toString() => 'UpdateMessageEvent(message: ${message.id})';
}

/// LoadCachedMessagesEvent - Load tin nhắn từ cache (Offline mode)
///
/// Trigger khi:
/// - App khởi động offline
/// - Network connection lost
///
/// Example:
/// ```dart
/// chatBloc.add(LoadCachedMessagesEvent(chatId: 'chat123'));
/// ```
class LoadCachedMessagesEvent extends ChatEvent {
  /// ID của chat cần load cached messages
  final String chatId;

  const LoadCachedMessagesEvent({required this.chatId});

  @override
  List<Object?> get props => [chatId];

  @override
  String toString() => 'LoadCachedMessagesEvent(chatId: $chatId)';
}
