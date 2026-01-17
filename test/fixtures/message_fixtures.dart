import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:chat_realtime/features/chat/domain/entities/message_entity.dart';
import 'package:chat_realtime/features/chat/data/models/message_model.dart';

/// Test Fixtures - Reusable Test Data
///
/// Tạo các instance test data để reuse trong nhiều test cases
/// Giúp code test clean hơn và dễ maintain
///
/// Best Practice:
/// - Tạo data có ý nghĩa (realistic data)
/// - Đặt tên rõ ràng (textMessage, imageMessage, etc.)
/// - Reuse fixtures thay vì tạo data mới mỗi test
class MessageFixtures {
  /// Text message fixture - Tin nhắn văn bản thông thường
  static MessageEntity textMessage() => MessageEntity(
    id: 'msg-001',
    chatId: 'chat-001',
    senderId: 'user-001',
    senderName: 'John Doe',
    content: 'Hello World! This is a test message.',
    timestamp: DateTime(2024, 1, 1, 12, 0, 0),
    isRead: false,
    messageType: 'text',
  );

  /// Image message fixture - Tin nhắn có ảnh đính kèm
  static MessageEntity imageMessage() => MessageEntity(
    id: 'msg-002',
    chatId: 'chat-001',
    senderId: 'user-002',
    senderName: 'Jane Smith',
    content: 'Check out this image!',
    timestamp: DateTime(2024, 1, 1, 12, 5, 0),
    isRead: true,
    imageUrl: 'https://example.com/images/test-image.jpg',
    messageType: 'image',
  );

  /// Read message fixture - Tin nhắn đã đọc
  static MessageEntity readMessage() => MessageEntity(
    id: 'msg-003',
    chatId: 'chat-001',
    senderId: 'user-001',
    senderName: 'John Doe',
    content: 'This message has been read',
    timestamp: DateTime(2024, 1, 1, 11, 30, 0),
    isRead: true,
    messageType: 'text',
  );

  /// Unread message fixture - Tin nhắn chưa đọc
  static MessageEntity unreadMessage() => MessageEntity(
    id: 'msg-004',
    chatId: 'chat-001',
    senderId: 'user-002',
    senderName: 'Jane Smith',
    content: 'This message is unread',
    timestamp: DateTime(2024, 1, 1, 12, 10, 0),
    isRead: false,
    messageType: 'text',
  );

  /// List of messages fixture - Danh sách tin nhắn cho test stream
  static List<MessageEntity> messageList() => [
    textMessage(),
    imageMessage(),
    readMessage(),
    unreadMessage(),
  ];

  /// Message Model fixture - Cho test Data Layer
  static MessageModel textMessageModel() => MessageModel(
    id: 'msg-001',
    chatId: 'chat-001',
    senderId: 'user-001',
    senderName: 'John Doe',
    content: 'Hello World! This is a test message.',
    timestamp: DateTime(2024, 1, 1, 12, 0, 0),
    isRead: false,
    messageType: 'text',
  );

  /// JSON fixture - Cho test serialization
  static Map<String, dynamic> messageJson() => {
    'id': 'msg-001',
    'chatId': 'chat-001',
    'senderId': 'user-001',
    'senderName': 'John Doe',
    'content': 'Hello World! This is a test message.',
    'timestamp': Timestamp.fromDate(DateTime(2024, 1, 1, 12, 0, 0)),
    'isRead': false,
    'messageType': 'text',
  };

  /// Empty message list - Cho test empty state
  static List<MessageEntity> emptyMessageList() => [];

  /// Large message list - Cho test pagination
  static List<MessageEntity> largeMessageList() {
    return List.generate(
      100,
      (index) => MessageEntity(
        id: 'msg-${index.toString().padLeft(3, '0')}',
        chatId: 'chat-001',
        senderId: index % 2 == 0 ? 'user-001' : 'user-002',
        senderName: index % 2 == 0 ? 'John Doe' : 'Jane Smith',
        content: 'Message number $index',
        timestamp: DateTime(2024, 1, 1, 12, 0, 0).add(Duration(minutes: index)),
        isRead: index % 3 == 0,
        messageType: 'text',
      ),
    );
  }
}
