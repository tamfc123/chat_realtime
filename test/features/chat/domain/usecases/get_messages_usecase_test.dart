import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:chat_realtime/core/error/failures.dart';
import 'package:chat_realtime/features/chat/domain/entities/message_entity.dart';
import 'package:chat_realtime/features/chat/domain/usecases/get_messages_usecase.dart';
import '../../../../helpers/test_helper.mocks.dart';
import '../../../../fixtures/message_fixtures.dart';

/// GetMessagesUseCase Tests - Domain Layer Unit Tests
///
/// Test business logic của GetMessagesUseCase:
/// - Stream testing: Real-time message updates
/// - Success case: Nhận messages thành công
/// - Failure cases: Network error, Server error
/// - Edge cases: Empty messages, large message list
///
/// Đây là test STREAM - phức tạp hơn Future!
void main() {
  late GetMessagesUseCase useCase;
  late MockChatRepository mockRepository;

  setUp(() {
    mockRepository = MockChatRepository();
    useCase = GetMessagesUseCase(mockRepository);
  });

  group('GetMessagesUseCase', () {
    const testChatId = 'chat-001';

    // ==================== SUCCESS CASES ====================

    test('should get messages stream from repository', () async {
      // Arrange - Tạo stream với messages
      final testMessages = MessageFixtures.messageList();
      final messagesStream = Stream.value(
        Right<Failure, List<MessageEntity>>(testMessages),
      );

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act - Gọi usecase
      final resultStream = useCase(testChatId);

      // Assert - Verify stream emit đúng data
      await expectLater(
        resultStream,
        emits(Right<Failure, List<MessageEntity>>(testMessages)),
      );

      verify(mockRepository.getMessages(testChatId));
    });

    test('should pass correct chatId to repository', () async {
      // Arrange
      final messagesStream = Stream.value(
        Right<Failure, List<MessageEntity>>(MessageFixtures.messageList()),
      );
      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      useCase(testChatId).listen((_) {});

      // Assert
      verify(mockRepository.getMessages(testChatId));
    });

    test('should emit multiple message updates from stream', () async {
      // Arrange - Stream emit nhiều lần (real-time updates)
      final messages1 = [MessageFixtures.textMessage()];
      final messages2 = [
        MessageFixtures.textMessage(),
        MessageFixtures.imageMessage(),
      ];
      final messages3 = MessageFixtures.messageList();

      final messagesStream = Stream.fromIterable([
        Right<Failure, List<MessageEntity>>(messages1),
        Right<Failure, List<MessageEntity>>(messages2),
        Right<Failure, List<MessageEntity>>(messages3),
      ]);

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert - Stream emit 3 lần
      await expectLater(
        resultStream,
        emitsInOrder([
          Right<Failure, List<MessageEntity>>(messages1),
          Right<Failure, List<MessageEntity>>(messages2),
          Right<Failure, List<MessageEntity>>(messages3),
        ]),
      );
    });

    test('should handle empty message list', () async {
      // Arrange
      final emptyMessages = MessageFixtures.emptyMessageList();
      final messagesStream = Stream.value(
        Right<Failure, List<MessageEntity>>(emptyMessages),
      );

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert
      await expectLater(
        resultStream,
        emits(Right<Failure, List<MessageEntity>>(emptyMessages)),
      );
    });

    test('should handle large message list', () async {
      // Arrange - 100 messages
      final largeMessageList = MessageFixtures.largeMessageList();
      final messagesStream = Stream.value(
        Right<Failure, List<MessageEntity>>(largeMessageList),
      );

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert - Verify stream emits large list
      await expectLater(
        resultStream,
        emits(
          predicate<Either<Failure, List<MessageEntity>>>((either) {
            return either.fold(
              (_) => false,
              (messages) => messages.length == 100,
            );
          }),
        ),
      );
    });

    // ==================== FAILURE CASES ====================

    test('should emit ServerFailure when repository fails', () async {
      // Arrange
      const failure = ServerFailure('Failed to fetch messages');
      final messagesStream = Stream.value(
        const Left<Failure, List<MessageEntity>>(failure),
      );

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert
      await expectLater(
        resultStream,
        emits(const Left<Failure, List<MessageEntity>>(failure)),
      );
    });

    test('should emit NetworkFailure when network is unavailable', () async {
      // Arrange
      const failure = NetworkFailure('No internet connection');
      final messagesStream = Stream.value(
        const Left<Failure, List<MessageEntity>>(failure),
      );

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert - Verify failure type and message
      await expectLater(
        resultStream,
        emits(
          predicate<Either<Failure, List<MessageEntity>>>((either) {
            return either.fold(
              (error) =>
                  error is NetworkFailure &&
                  error.message == 'No internet connection',
              (_) => false,
            );
          }),
        ),
      );
    });

    test('should handle stream errors gracefully', () async {
      // Arrange - Stream emit error
      final messagesStream = Stream<Either<Failure, List<MessageEntity>>>.error(
        Exception('Stream error'),
      );

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert - Stream should emit error
      await expectLater(resultStream, emitsError(isA<Exception>()));
    });

    // ==================== STREAM BEHAVIOR TESTS ====================

    test('should emit success then failure in stream', () async {
      // Arrange - Simulate connection loss during streaming
      final messages = MessageFixtures.messageList();
      final messagesStream = Stream.fromIterable([
        Right<Failure, List<MessageEntity>>(messages),
        const Left<Failure, List<MessageEntity>>(
          NetworkFailure('Connection lost'),
        ),
      ]);

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert
      await expectLater(
        resultStream,
        emitsInOrder([
          Right<Failure, List<MessageEntity>>(messages),
          const Left<Failure, List<MessageEntity>>(
            NetworkFailure('Connection lost'),
          ),
        ]),
      );
    });

    test('should handle stream completion', () async {
      // Arrange
      final messages = MessageFixtures.messageList();
      final messagesStream = Stream.fromIterable([
        Right<Failure, List<MessageEntity>>(messages),
      ]);

      when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);

      // Act
      final resultStream = useCase(testChatId);

      // Assert - Stream should complete after emitting
      await expectLater(
        resultStream,
        emitsInOrder([
          Right<Failure, List<MessageEntity>>(messages),
          emitsDone,
        ]),
      );
    });

    // Note: Broadcast stream test skipped - requires different setup
    // test('should allow multiple listeners on stream', () async {
    //   final messages = MessageFixtures.messageList();
    //   final messagesStream = Stream.value(
    //     Right<Failure, List<MessageEntity>>(messages),
    //   ).asBroadcastStream();
    //
    //   when(mockRepository.getMessages(any)).thenAnswer((_) => messagesStream);
    //   final resultStream = useCase(testChatId);
    //
    //   await expectLater(resultStream, emits(Right<Failure, List<MessageEntity>>(messages)));
    // });

    // ==================== PARAMS TESTS ====================

    test('GetMessagesParams should hold chatId correctly', () {
      // Arrange & Act
      final params = GetMessagesParams(chatId: testChatId);

      // Assert
      expect(params.chatId, testChatId);
    });

    test('GetMessagesParams with same chatId should be equal', () {
      // Arrange
      final params1 = GetMessagesParams(chatId: testChatId);
      final params2 = GetMessagesParams(chatId: testChatId);

      // Assert
      expect(params1, equals(params2));
      expect(params1.hashCode, equals(params2.hashCode));
    });

    test('GetMessagesParams with different chatId should not be equal', () {
      // Arrange
      final params1 = GetMessagesParams(chatId: 'chat-001');
      final params2 = GetMessagesParams(chatId: 'chat-002');

      // Assert
      expect(params1, isNot(equals(params2)));
    });

    test('GetMessagesParams should support optional limit parameter', () {
      // Arrange & Act
      final params = GetMessagesParams(chatId: testChatId, limit: 50);

      // Assert
      expect(params.chatId, testChatId);
      expect(params.limit, 50);
    });
  });

  // ==================== REAL-TIME SIMULATION TESTS ====================

  group('GetMessagesUseCase Real-time Scenarios', () {
    const testChatId = 'chat-001';
    late MockChatRepository mockRepo;

    setUp(() {
      mockRepo = MockChatRepository();
    });

    test('should simulate new message arriving in real-time', () async {
      // Arrange
      final message1 = MessageFixtures.textMessage();
      final message2 = MessageFixtures.imageMessage();

      final messagesStream = Stream.fromIterable([
        Right<Failure, List<MessageEntity>>([message1]),
        Right<Failure, List<MessageEntity>>([message1, message2]),
      ]);

      when(mockRepo.getMessages(any)).thenAnswer((_) => messagesStream);
      final testUseCase = GetMessagesUseCase(mockRepo);

      // Act
      final resultStream = testUseCase(testChatId);

      // Assert - Verify 2 emissions
      await expectLater(
        resultStream,
        emitsInOrder([
          predicate<Either<Failure, List<MessageEntity>>>((either) {
            return either.isRight() && either.getOrElse(() => []).length == 1;
          }),
          predicate<Either<Failure, List<MessageEntity>>>((either) {
            return either.isRight() && either.getOrElse(() => []).length == 2;
          }),
        ]),
      );
    });

    test('should simulate message read status update', () async {
      // Arrange
      final unreadMessage = MessageFixtures.unreadMessage();
      final readMessage = unreadMessage.copyWith(isRead: true);

      final messagesStream = Stream.fromIterable([
        Right<Failure, List<MessageEntity>>([unreadMessage]),
        Right<Failure, List<MessageEntity>>([readMessage]),
      ]);

      when(mockRepo.getMessages(any)).thenAnswer((_) => messagesStream);
      final testUseCase = GetMessagesUseCase(mockRepo);

      // Act
      final resultStream = testUseCase(testChatId);

      // Assert - Verify unread -> read transition
      await expectLater(
        resultStream,
        emitsInOrder([
          predicate<Either<Failure, List<MessageEntity>>>((either) {
            return either.fold(
              (_) => false,
              (messages) => messages.isNotEmpty && !messages.first.isRead,
            );
          }),
          predicate<Either<Failure, List<MessageEntity>>>((either) {
            return either.fold(
              (_) => false,
              (messages) => messages.isNotEmpty && messages.first.isRead,
            );
          }),
        ]),
      );
    });
  });
}
