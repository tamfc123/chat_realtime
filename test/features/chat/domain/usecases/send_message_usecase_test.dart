import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:chat_realtime/core/error/failures.dart';
import 'package:chat_realtime/features/chat/domain/usecases/send_message_usecase.dart';
import '../../../../helpers/test_helper.mocks.dart';
import '../../../../fixtures/message_fixtures.dart';

/// SendMessageUseCase Tests - Domain Layer Unit Tests
///
/// Test business logic của SendMessageUseCase:
/// - Success case: Gửi tin nhắn thành công
/// - Failure cases: Network error, Server error, Cache error
/// - Edge cases: Empty message, null values, etc.
///
/// Đây là test QUAN TRỌNG NHẤT - test business logic!
void main() {
  // Declare variables
  late SendMessageUseCase useCase;
  late MockChatRepository mockRepository;

  // setUp chạy TRƯỚC MỖI test
  setUp(() {
    mockRepository = MockChatRepository();
    useCase = SendMessageUseCase(mockRepository);
  });

  group('SendMessageUseCase', () {
    // Test data
    final testMessage = MessageFixtures.textMessage();
    final testParams = SendMessageParams(message: testMessage);

    // ==================== SUCCESS CASES ====================

    test('should send message successfully through repository', () async {
      // Arrange - Setup mock behavior
      // Khi gọi sendMessage với BẤT KỲ tham số nào -> trả về Right(null)
      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act - Gọi usecase
      final result = await useCase(testParams);

      // Assert - Kiểm tra kết quả
      expect(result, const Right(null)); // Success

      // Verify - Đảm bảo repository được gọi đúng
      verify(mockRepository.sendMessage(testMessage));

      // Verify không có interaction nào khác
      verifyNoMoreInteractions(mockRepository);
    });

    test('should pass correct message entity to repository', () async {
      // Arrange
      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act
      await useCase(testParams);

      // Assert - Verify message được pass đúng
      final captured = verify(mockRepository.sendMessage(captureAny)).captured;

      expect(captured.first, testMessage);
      expect(captured.first.id, testMessage.id);
      expect(captured.first.content, testMessage.content);
    });

    // ==================== FAILURE CASES ====================

    test(
      'should return ServerFailure when repository fails with server error',
      () async {
        // Arrange
        const failure = ServerFailure('Failed to send message to server');
        when(
          mockRepository.sendMessage(any),
        ).thenAnswer((_) async => const Left(failure));

        // Act
        final result = await useCase(testParams);

        // Assert
        expect(result, const Left(failure));
        expect(result.isLeft(), true);

        // Verify failure message
        result.fold(
          (error) => expect(error.message, 'Failed to send message to server'),
          (_) => fail('Should return failure'),
        );
      },
    );

    test('should return NetworkFailure when network is unavailable', () async {
      // Arrange
      const failure = NetworkFailure('No internet connection');
      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(testParams);

      // Assert
      expect(result, const Left(failure));
      expect(result.isLeft(), true);

      result.fold((error) {
        expect(error, isA<NetworkFailure>());
        expect(error.message, 'No internet connection');
      }, (_) => fail('Should return NetworkFailure'));
    });

    test('should return CacheFailure when local cache fails', () async {
      // Arrange
      const failure = CacheFailure('Failed to cache message');
      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(testParams);

      // Assert
      expect(result, const Left(failure));
      result.fold(
        (error) => expect(error, isA<CacheFailure>()),
        (_) => fail('Should return CacheFailure'),
      );
    });

    // ==================== EDGE CASES ====================

    test('should handle sending message with empty content', () async {
      // Arrange
      final emptyMessage = testMessage.copyWith(content: '');
      final params = SendMessageParams(message: emptyMessage);

      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Right(null));
      verify(mockRepository.sendMessage(emptyMessage));
    });

    test('should handle sending message with very long content', () async {
      // Arrange
      final longContent = 'A' * 10000; // 10,000 characters
      final longMessage = testMessage.copyWith(content: longContent);
      final params = SendMessageParams(message: longMessage);

      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Right(null));
      verify(mockRepository.sendMessage(longMessage));
    });

    test('should handle sending image message', () async {
      // Arrange
      final imageMessage = MessageFixtures.imageMessage();
      final params = SendMessageParams(message: imageMessage);

      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Right(null));
      verify(mockRepository.sendMessage(imageMessage));
    });

    test('should handle sending message with special characters', () async {
      // Arrange
      final specialContent = '🎉 Hello! @#\$%^&*() 你好 مرحبا';
      final specialMessage = testMessage.copyWith(content: specialContent);
      final params = SendMessageParams(message: specialMessage);

      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Right(null));
      verify(mockRepository.sendMessage(specialMessage));
    });

    // ==================== PARAMS TESTS ====================

    test('SendMessageParams should hold message correctly', () {
      // Arrange & Act
      final params = SendMessageParams(message: testMessage);

      // Assert
      expect(params.message, testMessage);
      expect(params.message.id, testMessage.id);
      expect(params.message.content, testMessage.content);
    });

    test('SendMessageParams with different messages should not be equal', () {
      // Arrange
      final params1 = SendMessageParams(message: testMessage);
      final params2 = SendMessageParams(
        message: MessageFixtures.imageMessage(),
      );

      // Assert
      expect(params1, isNot(equals(params2)));
    });
  });

  // ==================== INTEGRATION-LIKE TESTS ====================

  group('SendMessageUseCase Integration Scenarios', () {
    final testMessage = MessageFixtures.textMessage();

    test('should handle rapid consecutive message sends', () async {
      // Arrange
      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act - Gửi 5 tin nhắn liên tiếp
      final results = await Future.wait([
        useCase(SendMessageParams(message: testMessage.copyWith(id: 'msg-1'))),
        useCase(SendMessageParams(message: testMessage.copyWith(id: 'msg-2'))),
        useCase(SendMessageParams(message: testMessage.copyWith(id: 'msg-3'))),
        useCase(SendMessageParams(message: testMessage.copyWith(id: 'msg-4'))),
        useCase(SendMessageParams(message: testMessage.copyWith(id: 'msg-5'))),
      ]);

      // Assert - Tất cả đều thành công
      for (final result in results) {
        expect(result, const Right(null));
      }

      // Verify repository được gọi 5 lần
      verify(mockRepository.sendMessage(any)).called(5);
    });

    test('should handle mixed success and failure scenarios', () async {
      // Arrange - Mock trả về success rồi failure
      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Right(null));

      // Act - First call success
      final result1 = await useCase(SendMessageParams(message: testMessage));

      // Arrange - Change mock to return failure
      when(
        mockRepository.sendMessage(any),
      ).thenAnswer((_) async => const Left(ServerFailure('Error')));

      // Act - Second call failure
      final result2 = await useCase(SendMessageParams(message: testMessage));

      // Assert
      expect(result1, const Right(null));
      expect(result2, const Left(ServerFailure('Error')));
    });
  });
}
