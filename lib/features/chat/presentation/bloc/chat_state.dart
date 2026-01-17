import 'package:equatable/equatable.dart';
import '../../domain/entities/message_entity.dart';

/// ChatState - Base class cho tất cả Chat States
///
/// States represent trạng thái hiện tại của UI
/// Bloc emit states để UI rebuild
///
/// Sử dụng Equatable để so sánh states (trigger rebuild khi state thay đổi)
abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

/// ChatInitial - Trạng thái ban đầu
///
/// Khi:
/// - Bloc mới được khởi tạo
/// - Chưa load messages
class ChatInitial extends ChatState {
  const ChatInitial();

  @override
  String toString() => 'ChatInitial';
}

/// ChatLoading - Đang load messages
///
/// Khi:
/// - Đang fetch messages từ Firebase
/// - Đang gửi message
///
/// UI sẽ hiển thị loading indicator
class ChatLoading extends ChatState {
  const ChatLoading();

  @override
  String toString() => 'ChatLoading';
}

/// ChatLoaded - Messages đã được load thành công
///
/// Khi:
/// - Messages đã được fetch từ Firebase
/// - Stream emit messages mới
///
/// UI sẽ hiển thị danh sách messages
class ChatLoaded extends ChatState {
  /// Danh sách messages
  final List<MessageEntity> messages;

  /// Chat ID hiện tại
  final String chatId;

  const ChatLoaded({required this.messages, required this.chatId});

  @override
  List<Object?> get props => [messages, chatId];

  @override
  String toString() =>
      'ChatLoaded(messages: ${messages.length}, chatId: $chatId)';

  /// CopyWith method - Tạo state mới với messages updated
  ///
  /// Useful khi stream emit messages mới
  ChatLoaded copyWith({List<MessageEntity>? messages, String? chatId}) {
    return ChatLoaded(
      messages: messages ?? this.messages,
      chatId: chatId ?? this.chatId,
    );
  }
}

/// ChatError - Có lỗi xảy ra
///
/// Khi:
/// - Lỗi khi fetch messages
/// - Lỗi khi gửi message
/// - Network error
///
/// UI sẽ hiển thị error message
class ChatError extends ChatState {
  /// Error message
  final String message;

  const ChatError({required this.message});

  @override
  List<Object?> get props => [message];

  @override
  String toString() => 'ChatError(message: $message)';
}

/// ChatSending - Đang gửi message
///
/// Khi:
/// - User nhấn send và message đang được gửi
///
/// UI có thể hiển thị loading indicator trên input field
/// hoặc disable send button
class ChatSending extends ChatState {
  /// Messages hiện tại (để UI vẫn hiển thị messages)
  final List<MessageEntity> messages;

  /// Chat ID
  final String chatId;

  const ChatSending({required this.messages, required this.chatId});

  @override
  List<Object?> get props => [messages, chatId];

  @override
  String toString() => 'ChatSending(messages: ${messages.length})';
}

/// ChatOffline - Offline mode (hiển thị cached messages)
///
/// Khi:
/// - Không có internet
/// - Load messages từ cache
///
/// UI sẽ hiển thị indicator "Offline mode"
class ChatOffline extends ChatState {
  /// Cached messages
  final List<MessageEntity> messages;

  /// Chat ID
  final String chatId;

  const ChatOffline({required this.messages, required this.chatId});

  @override
  List<Object?> get props => [messages, chatId];

  @override
  String toString() => 'ChatOffline(messages: ${messages.length})';
}

/// ChatEmpty - Không có messages
///
/// Khi:
/// - Chat mới tạo, chưa có tin nhắn nào
/// - Messages đã được load nhưng list rỗng
///
/// UI sẽ hiển thị empty state (ví dụ: "No messages yet")
class ChatEmpty extends ChatState {
  /// Chat ID
  final String chatId;

  const ChatEmpty({required this.chatId});

  @override
  List<Object?> get props => [chatId];

  @override
  String toString() => 'ChatEmpty(chatId: $chatId)';
}
