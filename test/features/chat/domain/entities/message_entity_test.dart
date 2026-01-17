import 'package:flutter_test/flutter_test.dart';
import 'package:chat_realtime/features/chat/domain/entities/message_entity.dart';
import 'package:equatable/equatable.dart';
import '../../../../fixtures/message_fixtures.dart';

/// MessageEntity Tests - Domain Layer Unit Tests
///
/// Test các tính năng của MessageEntity:
/// - Equatable behavior (so sánh objects)
/// - copyWith method (immutable updates)
/// - Props equality
///
/// Đây là test ĐƠN GIẢN NHẤT - bắt đầu từ đây để làm quen!
void main() {
  // Group tests theo chức năng
  group('MessageEntity', () {
    // Test 1: Kiểm tra MessageEntity có phải là Equatable không
    test('should be a subclass of Equatable', () {
      // Arrange - Chuẩn bị data
      final message = MessageFixtures.textMessage();

      // Assert - Kiểm tra kết quả
      expect(message, isA<Equatable>());
    });

    // Test 2: Hai instance với cùng giá trị phải bằng nhau
    test('two instances with same values should be equal', () {
      // Arrange
      final message1 = MessageEntity(
        id: 'msg-001',
        chatId: 'chat-001',
        senderId: 'user-001',
        senderName: 'John',
        content: 'Hello',
        timestamp: DateTime(2024, 1, 1),
        isRead: false,
        messageType: 'text',
      );

      final message2 = MessageEntity(
        id: 'msg-001',
        chatId: 'chat-001',
        senderId: 'user-001',
        senderName: 'John',
        content: 'Hello',
        timestamp: DateTime(2024, 1, 1),
        isRead: false,
        messageType: 'text',
      );

      // Assert - Equatable sẽ so sánh theo giá trị, không phải reference
      expect(message1, equals(message2));
      expect(message1.hashCode, equals(message2.hashCode));
    });

    // Test 3: Hai instance với giá trị khác nhau phải KHÔNG bằng nhau
    test('two instances with different values should not be equal', () {
      // Arrange
      final message1 = MessageFixtures.textMessage();
      final message2 = MessageFixtures.imageMessage();

      // Assert
      expect(message1, isNot(equals(message2)));
    });

    // Test 4: copyWith phải tạo instance mới với giá trị updated
    test('copyWith should return new instance with updated values', () {
      // Arrange
      final original = MessageFixtures.textMessage();

      // Act - Gọi copyWith để update isRead
      final updated = original.copyWith(isRead: true);

      // Assert
      expect(updated.isRead, true); // Giá trị mới
      expect(original.isRead, false); // Original không thay đổi (immutable)
      expect(updated.id, original.id); // Các field khác giữ nguyên
      expect(updated.content, original.content);
    });

    // Test 5: copyWith với nhiều fields
    test('copyWith should update multiple fields correctly', () {
      // Arrange
      final original = MessageFixtures.textMessage();

      // Act
      final updated = original.copyWith(
        content: 'Updated content',
        isRead: true,
        imageUrl: 'https://example.com/new-image.jpg',
      );

      // Assert
      expect(updated.content, 'Updated content');
      expect(updated.isRead, true);
      expect(updated.imageUrl, 'https://example.com/new-image.jpg');
      // Fields không update giữ nguyên
      expect(updated.id, original.id);
      expect(updated.senderId, original.senderId);
    });

    // Test 6: copyWith không truyền tham số nào phải trả về bản sao giống hệt
    test('copyWith with no parameters should return identical copy', () {
      // Arrange
      final original = MessageFixtures.textMessage();

      // Act
      final copy = original.copyWith();

      // Assert
      expect(copy, equals(original));
      expect(copy == original, true); // Equatable comparison
    });

    // Test 7: Props phải chứa tất cả fields
    test('props should contain all fields for equality comparison', () {
      // Arrange
      final message = MessageFixtures.textMessage();

      // Assert - Kiểm tra số lượng props
      expect(message.props.length, 9); // 9 fields trong MessageEntity
    });

    // Test 8: toString phải trả về string có ý nghĩa
    test('toString should return meaningful string representation', () {
      // Arrange
      final message = MessageFixtures.textMessage();

      // Act
      final stringRepresentation = message.toString();

      // Assert
      expect(stringRepresentation, contains('MessageEntity'));
      expect(stringRepresentation, contains(message.id));
      expect(stringRepresentation, contains(message.content));
    });

    // Test 9: Default values phải đúng
    test('should have correct default values', () {
      // Arrange & Act
      final message = MessageEntity(
        id: 'test-id',
        chatId: 'test-chat',
        senderId: 'test-sender',
        senderName: 'Test User',
        content: 'Test content',
        timestamp: DateTime.now(),
        // Không truyền isRead, imageUrl, messageType
      );

      // Assert - Kiểm tra default values
      expect(message.isRead, false); // Default = false
      expect(message.imageUrl, null); // Default = null
      expect(message.messageType, 'text'); // Default = 'text'
    });
  });

  // Group riêng cho edge cases
  group('MessageEntity Edge Cases', () {
    test('should handle empty content', () {
      final message = MessageFixtures.textMessage().copyWith(content: '');
      expect(message.content, '');
    });

    test('should handle very long content', () {
      final longContent = 'A' * 10000; // 10,000 characters
      final message = MessageFixtures.textMessage().copyWith(
        content: longContent,
      );
      expect(message.content.length, 10000);
    });

    test('should handle special characters in content', () {
      final specialContent = '🎉 Hello! @#\$%^&*() 你好 مرحبا';
      final message = MessageFixtures.textMessage().copyWith(
        content: specialContent,
      );
      expect(message.content, specialContent);
    });
  });
}
