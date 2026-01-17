import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_repository.dart';

/// GetMessagesUseCase - UseCase để lấy danh sách tin nhắn real-time
///
/// Khác với SendMessageUseCase (Future-based), UseCase này trả về Stream
/// để support real-time updates từ Firebase
///
/// Clean Architecture principles:
/// - UseCase chứa business logic thuần túy
/// - Không phụ thuộc vào UI hay framework
/// - Phụ thuộc vào Repository interface
///
/// Flow:
/// 1. UI gọi UseCase với chatId
/// 2. UseCase gọi Repository.getMessages() -> trả về Stream
/// 3. Stream emit mỗi khi có tin nhắn mới từ Firebase
/// 4. UI (Bloc) lắng nghe Stream và update state
class GetMessagesUseCase {
  /// Repository dependency (injected qua constructor)
  final ChatRepository repository;

  /// Constructor - Dependency Injection
  GetMessagesUseCase(this.repository);

  /// Execute UseCase
  ///
  /// Input:
  /// - [chatId]: ID của phòng chat
  ///
  /// Output:
  /// - Stream of `Either<Failure, List<MessageEntity>>`
  /// - Stream sẽ emit mỗi khi có tin nhắn mới
  ///
  /// Example usage (trong Bloc):
  /// ```dart
  /// // Trong Bloc event handler
  /// await _messagesSubscription?.cancel(); // Cancel subscription cũ
  ///
  /// _messagesSubscription = getMessagesUseCase(chatId).listen(
  ///   (either) {
  ///     either.fold(
  ///       (failure) => emit(ChatError(failure.message)),
  ///       (messages) => emit(ChatLoaded(messages)),
  ///     );
  ///   },
  /// );
  /// ```
  ///
  /// Important:
  /// - Nhớ cancel subscription khi không dùng nữa (trong Bloc.close())
  /// - Stream sẽ tự động update khi có tin nhắn mới
  Stream<Either<Failure, List<MessageEntity>>> call(String chatId) {
    // Có thể thêm business logic ở đây nếu cần
    // Ví dụ: filter messages, sort messages, etc.

    // Gọi repository để lấy stream tin nhắn
    return repository.getMessages(chatId);
  }
}

/// GetMessagesParams - Parameters cho GetMessagesUseCase (Optional)
///
/// Hiện tại chỉ cần chatId nên có thể pass trực tiếp String
/// Nhưng nếu cần thêm parameters (limit, offset, filter, etc.)
/// thì nên dùng class này
///
/// Example với params:
/// ```dart
/// class GetMessagesParams {
///   final String chatId;
///   final int limit;
///   final DateTime? startAfter;
///
///   GetMessagesParams({
///     required this.chatId,
///     this.limit = 50,
///     this.startAfter,
///   });
/// }
/// ```
class GetMessagesParams {
  /// ID của phòng chat
  final String chatId;

  /// Số lượng tin nhắn tối đa (pagination)
  final int? limit;

  /// Lấy tin nhắn sau thời điểm này (pagination)
  final DateTime? startAfter;

  /// Constructor
  GetMessagesParams({required this.chatId, this.limit, this.startAfter});

  /// Equality operator
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GetMessagesParams &&
        other.chatId == chatId &&
        other.limit == limit &&
        other.startAfter == startAfter;
  }

  /// HashCode
  @override
  int get hashCode => chatId.hashCode ^ limit.hashCode ^ startAfter.hashCode;

  /// ToString
  @override
  String toString() =>
      'GetMessagesParams(chatId: $chatId, limit: $limit, startAfter: $startAfter)';
}
