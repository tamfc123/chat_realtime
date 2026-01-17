import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/error/exceptions.dart';
import '../models/message_model.dart';

/// ChatLocalDataSource - Interface cho Local Data Source
///
/// Định nghĩa các method để tương tác với Hive (local cache)
abstract class ChatLocalDataSource {
  /// Cache tin nhắn vào local storage
  Future<void> cacheMessage(MessageModel message);

  /// Cache nhiều tin nhắn cùng lúc
  Future<void> cacheMessages(List<MessageModel> messages);

  /// Lấy tin nhắn đã cache theo chatId
  Future<List<MessageModel>> getCachedMessages(String chatId);

  /// Xóa cache của một chat
  Future<void> clearChatCache(String chatId);

  /// Xóa toàn bộ cache
  Future<void> clearAllCache();
}

/// ChatLocalDataSourceImpl - Implementation với Hive
///
/// Xử lý tất cả operations với Hive:
/// - Cache messages cho offline access
/// - CRUD operations
/// - Error handling
class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  /// Hive box cho messages (injected)
  final Box<Map<dynamic, dynamic>> messageBox;

  /// Constructor - Dependency Injection
  ChatLocalDataSourceImpl({required this.messageBox});

  @override
  Future<void> cacheMessage(MessageModel message) async {
    try {
      // Lưu message vào Hive với key = messageId
      await messageBox.put(message.id, message.toJson());
    } catch (e) {
      throw CacheException('Failed to cache message: $e');
    }
  }

  @override
  Future<void> cacheMessages(List<MessageModel> messages) async {
    try {
      // Batch write - hiệu quả hơn khi cache nhiều messages
      final Map<String, Map<String, dynamic>> messagesToCache = {};

      for (final message in messages) {
        messagesToCache[message.id] = message.toJson();
      }

      await messageBox.putAll(messagesToCache);
    } catch (e) {
      throw CacheException('Failed to cache messages: $e');
    }
  }

  @override
  Future<List<MessageModel>> getCachedMessages(String chatId) async {
    try {
      // Lấy tất cả messages từ Hive
      final allMessages = messageBox.values.toList();

      // Filter messages theo chatId
      final chatMessages =
          allMessages
              .where((messageJson) {
                try {
                  // Convert Map<dynamic, dynamic> sang Map<String, dynamic>
                  final json = Map<String, dynamic>.from(messageJson);
                  return json['chatId'] == chatId;
                } catch (e) {
                  // Skip malformed data
                  return false;
                }
              })
              .map((messageJson) {
                // Convert sang MessageModel
                final json = Map<String, dynamic>.from(messageJson);
                return MessageModel.fromJson(json);
              })
              .toList();

      // Sort theo timestamp (ascending - cũ → mới)
      chatMessages.sort((a, b) => a.timestamp.compareTo(b.timestamp));

      return chatMessages;
    } catch (e) {
      throw CacheException('Failed to get cached messages: $e');
    }
  }

  @override
  Future<void> clearChatCache(String chatId) async {
    try {
      // Lấy tất cả keys của messages thuộc chatId
      final keysToDelete = <String>[];

      for (final entry in messageBox.toMap().entries) {
        try {
          final json = Map<String, dynamic>.from(entry.value);
          if (json['chatId'] == chatId) {
            keysToDelete.add(entry.key.toString());
          }
        } catch (e) {
          // Skip malformed data
          continue;
        }
      }

      // Xóa tất cả messages của chat này
      await messageBox.deleteAll(keysToDelete);
    } catch (e) {
      throw CacheException('Failed to clear chat cache: $e');
    }
  }

  @override
  Future<void> clearAllCache() async {
    try {
      // Xóa toàn bộ cache
      await messageBox.clear();
    } catch (e) {
      throw CacheException('Failed to clear all cache: $e');
    }
  }

  /// Helper method: Lấy một message theo ID (optional)
  Future<MessageModel?> getCachedMessageById(String messageId) async {
    try {
      final messageJson = messageBox.get(messageId);

      if (messageJson == null) return null;

      final json = Map<String, dynamic>.from(messageJson);
      return MessageModel.fromJson(json);
    } catch (e) {
      throw CacheException('Failed to get cached message: $e');
    }
  }

  /// Helper method: Xóa một message theo ID (optional)
  Future<void> deleteCachedMessage(String messageId) async {
    try {
      await messageBox.delete(messageId);
    } catch (e) {
      throw CacheException('Failed to delete cached message: $e');
    }
  }

  /// Helper method: Kiểm tra xem có cache không
  bool hasCache() {
    return messageBox.isNotEmpty;
  }

  /// Helper method: Đếm số lượng messages đã cache
  int getCacheCount() {
    return messageBox.length;
  }
}
