import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/message_entity.dart';

/// ChatRepository - Repository Interface (Abstract Class)
///
/// Đây là "hợp đồng" (contract) định nghĩa các method mà Data Layer phải implement
///
/// Clean Architecture principles:
/// - Domain Layer chỉ định nghĩa INTERFACE, không implement
/// - Data Layer sẽ implement interface này
/// - UseCase sẽ phụ thuộc vào interface này, không phụ thuộc vào implementation
///
/// Benefits:
/// - Dependency Inversion: Domain không phụ thuộc vào Data
/// - Testability: Dễ dàng mock repository cho testing
/// - Flexibility: Có thể swap implementation (Firebase -> API, etc.)
abstract class ChatRepository {
  /// Gửi tin nhắn
  ///
  /// Input:
  /// - [message]: MessageEntity cần gửi
  ///
  /// Output:
  /// - `Right(void)`: Gửi thành công
  /// - `Left(Failure)`: Gửi thất bại
  ///
  /// Example:
  /// ```dart
  /// final result = await repository.sendMessage(message);
  /// result.fold(
  ///   (failure) => print('Error: ${failure.message}'),
  ///   (_) => print('Message sent successfully'),
  /// );
  /// ```
  Future<Either<Failure, void>> sendMessage(MessageEntity message);

  /// Lấy danh sách tin nhắn theo chatId (Real-time Stream)
  ///
  /// Input:
  /// - [chatId]: ID của phòng chat
  ///
  /// Output:
  /// - Stream of `Either<Failure, List<MessageEntity>>`
  /// - Stream sẽ emit mỗi khi có tin nhắn mới
  ///
  /// Example:
  /// ```dart
  /// repository.getMessages(chatId).listen((either) {
  ///   either.fold(
  ///     (failure) => print('Error: ${failure.message}'),
  ///     (messages) => print('Received ${messages.length} messages'),
  ///   );
  /// });
  /// ```
  Stream<Either<Failure, List<MessageEntity>>> getMessages(String chatId);

  /// Đánh dấu tin nhắn đã đọc
  ///
  /// Input:
  /// - [messageId]: ID của tin nhắn cần đánh dấu
  ///
  /// Output:
  /// - `Right(void)`: Đánh dấu thành công
  /// - `Left(Failure)`: Đánh dấu thất bại
  ///
  /// Example:
  /// ```dart
  /// final result = await repository.markAsRead(messageId);
  /// ```
  Future<Either<Failure, void>> markAsRead(String messageId);

  /// Lấy tin nhắn từ local cache (Hive)
  ///
  /// Input:
  /// - [chatId]: ID của phòng chat
  ///
  /// Output:
  /// - `Right(List<MessageEntity>)`: Danh sách tin nhắn từ cache
  /// - `Left(Failure)`: Lỗi khi đọc cache
  ///
  /// Use case:
  /// - Hiển thị tin nhắn khi offline
  /// - Load nhanh tin nhắn cũ khi mở app
  ///
  /// Example:
  /// ```dart
  /// final result = await repository.getCachedMessages(chatId);
  /// result.fold(
  ///   (failure) => print('No cached messages'),
  ///   (messages) => print('Loaded ${messages.length} cached messages'),
  /// );
  /// ```
  Future<Either<Failure, List<MessageEntity>>> getCachedMessages(String chatId);

  /// Xóa tin nhắn (Optional - có thể implement sau)
  ///
  /// Input:
  /// - [messageId]: ID của tin nhắn cần xóa
  ///
  /// Output:
  /// - `Right(void)`: Xóa thành công
  /// - `Left(Failure)`: Xóa thất bại
  Future<Either<Failure, void>> deleteMessage(String messageId);

  /// Cập nhật tin nhắn (Optional - cho tính năng edit message)
  ///
  /// Input:
  /// - [message]: MessageEntity đã được cập nhật
  ///
  /// Output:
  /// - `Right(void)`: Cập nhật thành công
  /// - `Left(Failure)`: Cập nhật thất bại
  Future<Either<Failure, void>> updateMessage(MessageEntity message);
}
