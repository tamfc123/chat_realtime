import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_repository.dart';

/// SendMessageUseCase - UseCase để gửi tin nhắn
///
/// Clean Architecture principles:
/// - UseCase chứa business logic thuần túy
/// - Không phụ thuộc vào UI hay framework
/// - Phụ thuộc vào Repository interface, không phụ thuộc implementation
///
/// Flow:
/// 1. UI gọi UseCase với SendMessageParams
/// 2. UseCase gọi Repository.sendMessage()
/// 3. Repository trả về `Either<Failure, void>`
/// 4. UseCase forward kết quả về UI (qua Bloc)
class SendMessageUseCase implements UseCase<void, SendMessageParams> {
  /// Repository dependency (injected qua constructor)
  final ChatRepository repository;

  /// Constructor - Dependency Injection
  SendMessageUseCase(this.repository);

  /// Execute UseCase
  ///
  /// Input:
  /// - [params]: SendMessageParams chứa MessageEntity
  ///
  /// Output:
  /// - `Right(void)`: Gửi thành công
  /// - `Left(Failure)`: Gửi thất bại
  ///
  /// Example usage (trong Bloc):
  /// ```dart
  /// final result = await sendMessageUseCase(
  ///   SendMessageParams(message: messageEntity),
  /// );
  ///
  /// result.fold(
  ///   (failure) => emit(ChatError(failure.message)),
  ///   (_) => emit(ChatSent()),
  /// );
  /// ```
  @override
  Future<Either<Failure, void>> call(SendMessageParams params) async {
    // Có thể thêm business logic ở đây nếu cần
    // Ví dụ: validate message, check permissions, etc.

    // Gọi repository để gửi tin nhắn
    return await repository.sendMessage(params.message);
  }
}

/// SendMessageParams - Parameters cho SendMessageUseCase
///
/// Encapsulate tất cả parameters cần thiết để gửi tin nhắn
///
/// Benefits:
/// - Type-safe parameters
/// - Dễ dàng thêm parameters mới mà không break existing code
/// - Clear và explicit về những gì UseCase cần
class SendMessageParams {
  /// Message entity cần gửi
  final MessageEntity message;

  /// Constructor
  SendMessageParams({required this.message});

  /// Equality operator (optional, useful cho testing)
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SendMessageParams && other.message == message;
  }

  /// HashCode (optional, useful cho testing)
  @override
  int get hashCode => message.hashCode;

  /// ToString (useful cho debugging)
  @override
  String toString() => 'SendMessageParams(message: $message)';
}
