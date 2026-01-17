import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/message_entity.dart';

/// MessageModel - Data model cho Message
///
/// Extends MessageEntity và thêm khả năng serialize/deserialize
/// để tương tác với Firebase Firestore
///
/// Clean Architecture:
/// - Model thuộc Data Layer
/// - Model extends Entity (Domain Layer)
/// - Model biết cách convert to/from JSON (Firebase)
/// - Entity không biết gì về JSON hay Firebase
class MessageModel extends MessageEntity {
  /// Constructor
  const MessageModel({
    required super.id,
    required super.chatId,
    required super.senderId,
    required super.senderName,
    required super.content,
    required super.timestamp,
    super.isRead,
    super.imageUrl,
    super.messageType,
  });

  /// Factory: Convert từ JSON (Firebase) sang MessageModel
  ///
  /// Sử dụng khi đọc data từ Firestore
  ///
  /// Example:
  /// ```dart
  /// final doc = await firestore.collection('messages').doc(id).get();
  /// final message = MessageModel.fromJson(doc.data()!);
  /// ```
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] as String,
      chatId: json['chatId'] as String,
      senderId: json['senderId'] as String,
      senderName: json['senderName'] as String,
      content: json['content'] as String,
      timestamp: (json['timestamp'] as Timestamp).toDate(),
      isRead: json['isRead'] as bool? ?? false,
      imageUrl: json['imageUrl'] as String?,
      messageType: json['messageType'] as String? ?? 'text',
    );
  }

  /// Method: Convert từ MessageModel sang JSON (Map)
  ///
  /// Sử dụng khi ghi data lên Firestore
  ///
  /// Example:
  /// ```dart
  /// final message = MessageModel(...);
  /// await firestore.collection('messages').doc(message.id).set(
  ///   message.toJson(),
  /// );
  /// ```
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chatId': chatId,
      'senderId': senderId,
      'senderName': senderName,
      'content': content,
      'timestamp': Timestamp.fromDate(timestamp),
      'isRead': isRead,
      'imageUrl': imageUrl,
      'messageType': messageType,
    };
  }

  /// Factory: Convert từ MessageEntity sang MessageModel
  ///
  /// Sử dụng khi cần convert từ Domain Entity sang Data Model
  /// (VD: trong Repository khi nhận MessageEntity từ UseCase)
  ///
  /// Example:
  /// ```dart
  /// // Trong Repository
  /// Future<void> sendMessage(MessageEntity entity) async {
  ///   final model = MessageModel.fromEntity(entity);
  ///   await firestore.collection('messages').doc(model.id).set(
  ///     model.toJson(),
  ///   );
  /// }
  /// ```
  factory MessageModel.fromEntity(MessageEntity entity) {
    return MessageModel(
      id: entity.id,
      chatId: entity.chatId,
      senderId: entity.senderId,
      senderName: entity.senderName,
      content: entity.content,
      timestamp: entity.timestamp,
      isRead: entity.isRead,
      imageUrl: entity.imageUrl,
      messageType: entity.messageType,
    );
  }

  /// Factory: Convert từ Firestore DocumentSnapshot
  ///
  /// Convenience method để convert trực tiếp từ DocumentSnapshot
  ///
  /// Example:
  /// ```dart
  /// final doc = await firestore.collection('messages').doc(id).get();
  /// final message = MessageModel.fromDocument(doc);
  /// ```
  factory MessageModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MessageModel.fromJson(data);
  }

  /// CopyWith method - Override từ MessageEntity
  ///
  /// Trả về MessageModel thay vì MessageEntity
  @override
  MessageModel copyWith({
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
    return MessageModel(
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
}
