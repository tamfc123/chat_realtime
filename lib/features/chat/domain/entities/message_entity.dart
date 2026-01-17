import 'package:equatable/equatable.dart';

/// MessageEntity - Pure domain model cho tin nhắn
///
/// Đây là Entity thuần túy, không phụ thuộc vào bất kỳ framework nào
/// (Flutter-independent, Firebase-independent)
///
/// Sử dụng Equatable để so sánh các instance dựa trên giá trị
/// thay vì reference (giúp Bloc detect state changes)
class MessageEntity extends Equatable {
  /// ID duy nhất của tin nhắn
  final String id;

  /// ID của phòng chat chứa tin nhắn này
  final String chatId;

  /// ID của người gửi
  final String senderId;

  /// Tên người gửi (để hiển thị)
  final String senderName;

  /// Nội dung tin nhắn
  final String content;

  /// Thời gian gửi tin nhắn
  final DateTime timestamp;

  /// Trạng thái đã đọc
  final bool isRead;

  /// URL của ảnh đính kèm (optional)
  final String? imageUrl;

  /// Loại tin nhắn (text, image, file)
  /// Default: 'text'
  final String messageType;

  /// Constructor
  const MessageEntity({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.timestamp,
    this.isRead = false,
    this.imageUrl,
    this.messageType = 'text',
  });

  /// Props cho Equatable
  /// Equatable sẽ dùng các props này để so sánh 2 instance
  /// Nếu tất cả props giống nhau -> 2 instance được coi là bằng nhau
  @override
  List<Object?> get props => [
    id,
    chatId,
    senderId,
    senderName,
    content,
    timestamp,
    isRead,
    imageUrl,
    messageType,
  ];

  /// CopyWith method - Tạo instance mới với một số field thay đổi
  ///
  /// Useful cho việc update state immutably
  ///
  /// Example:
  /// ```dart
  /// final updatedMessage = message.copyWith(isRead: true);
  /// ```
  MessageEntity copyWith({
    String? id,
    String? chatId,
    String? senderId,
    String? senderName,
    String? content,
    DateTime? timestamp,
    bool? isRead,
    String? imageUrl,
    String? messageType,
  }) {
    return MessageEntity(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      imageUrl: imageUrl ?? this.imageUrl,
      messageType: messageType ?? this.messageType,
    );
  }

  /// ToString method cho debugging
  @override
  String toString() {
    return 'MessageEntity(id: $id, senderId: $senderId, content: $content, timestamp: $timestamp)';
  }
}
