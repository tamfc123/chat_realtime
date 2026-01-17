import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/message_model.dart';

/// ChatRemoteDataSource - Interface cho Remote Data Source
///
/// Định nghĩa các method để tương tác với Firebase Firestore
abstract class ChatRemoteDataSource {
  /// Gửi tin nhắn lên Firebase
  Future<void> sendMessage(MessageModel message);

  /// Lấy danh sách tin nhắn theo chatId (Stream - real-time)
  Stream<List<MessageModel>> getMessages(String chatId);

  /// Đánh dấu tin nhắn đã đọc
  Future<void> markAsRead(String messageId);

  /// Xóa tin nhắn
  Future<void> deleteMessage(String messageId);

  /// Cập nhật tin nhắn
  Future<void> updateMessage(MessageModel message);
}

/// ChatRemoteDataSourceImpl - Implementation với Firebase Firestore
///
/// Xử lý tất cả operations với Firebase:
/// - CRUD operations cho messages
/// - Real-time streaming
/// - Error handling
class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  /// Firebase Firestore instance (injected)
  final FirebaseFirestore firestore;

  /// Constructor - Dependency Injection
  ChatRemoteDataSourceImpl({required this.firestore});

  @override
  Future<void> sendMessage(MessageModel message) async {
    try {
      // Ghi tin nhắn lên Firestore
      await firestore
          .collection(FirebaseConstants.messagesCollection)
          .doc(message.id)
          .set(message.toJson());
    } on FirebaseException catch (e) {
      // Firebase-specific errors
      throw ServerException('Firebase error: ${e.message ?? e.code}');
    } catch (e) {
      // Generic errors
      throw ServerException('Failed to send message: $e');
    }
  }

  @override
  Stream<List<MessageModel>> getMessages(String chatId) {
    try {
      // Lắng nghe real-time updates từ Firestore
      // TODO: Add back .orderBy() after creating Firebase Index
      return firestore
          .collection(FirebaseConstants.messagesCollection)
          .where(FirebaseConstants.chatIdField, isEqualTo: chatId)
          // .orderBy(FirebaseConstants.timestampField, descending: false) // Commented out - needs index
          .snapshots()
          .map((snapshot) {
            // Convert mỗi document thành MessageModel
            final messages =
                snapshot.docs
                    .map((doc) {
                      try {
                        return MessageModel.fromDocument(doc);
                      } catch (e) {
                        // Silently skip malformed messages
                        // `TODO: Add proper logging in production`
                        return null;
                      }
                    })
                    .whereType<MessageModel>()
                    .toList(); // Filter out nulls

            // Sort in memory since we can't use orderBy without index
            messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));
            return messages;
          });
    } catch (e) {
      // Nếu có lỗi khi setup stream, throw exception
      throw ServerException('Failed to get messages stream: $e');
    }
  }

  @override
  Future<void> markAsRead(String messageId) async {
    try {
      // Update field isRead = true
      await firestore
          .collection(FirebaseConstants.messagesCollection)
          .doc(messageId)
          .update({FirebaseConstants.isReadField: true});
    } on FirebaseException catch (e) {
      throw ServerException('Firebase error: ${e.message ?? e.code}');
    } catch (e) {
      throw ServerException('Failed to mark message as read: $e');
    }
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    try {
      // Xóa document từ Firestore
      await firestore
          .collection(FirebaseConstants.messagesCollection)
          .doc(messageId)
          .delete();
    } on FirebaseException catch (e) {
      throw ServerException('Firebase error: ${e.message ?? e.code}');
    } catch (e) {
      throw ServerException('Failed to delete message: $e');
    }
  }

  @override
  Future<void> updateMessage(MessageModel message) async {
    try {
      // Update toàn bộ document
      await firestore
          .collection(FirebaseConstants.messagesCollection)
          .doc(message.id)
          .update(message.toJson());
    } on FirebaseException catch (e) {
      throw ServerException('Firebase error: ${e.message ?? e.code}');
    } catch (e) {
      throw ServerException('Failed to update message: $e');
    }
  }

  /// Helper method: Lấy tin nhắn theo pagination (optional - for future)
  ///
  /// Useful cho load more messages
  Future<List<MessageModel>> getMessagesPaginated({
    required String chatId,
    int limit = 50,
    DocumentSnapshot? startAfter,
  }) async {
    try {
      Query query = firestore
          .collection(FirebaseConstants.messagesCollection)
          .where(FirebaseConstants.chatIdField, isEqualTo: chatId)
          .orderBy(FirebaseConstants.timestampField, descending: true)
          .limit(limit);

      // Nếu có startAfter, thêm vào query
      if (startAfter != null) {
        query = query.startAfterDocument(startAfter);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => MessageModel.fromDocument(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Firebase error: ${e.message ?? e.code}');
    } catch (e) {
      throw ServerException('Failed to get paginated messages: $e');
    }
  }
}
