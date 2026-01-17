import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_local_data_source.dart';
import '../datasources/chat_remote_data_source.dart';
import '../models/message_model.dart';

/// ChatRepositoryImpl - Implementation của ChatRepository
///
/// Đây là "cầu nối" giữa Domain Layer và Data Layer
///
/// Responsibilities:
/// - Coordinate Remote (Firebase) và Local (Hive) data sources
/// - Convert Exceptions thành Failures
/// - Convert Models thành Entities
/// - Implement business logic cho caching strategy
class ChatRepositoryImpl implements ChatRepository {
  /// Remote data source (Firebase)
  final ChatRemoteDataSource remoteDataSource;

  /// Local data source (Hive)
  final ChatLocalDataSource localDataSource;

  /// Constructor - Dependency Injection
  ChatRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, void>> sendMessage(MessageEntity message) async {
    try {
      // Convert Entity → Model
      final messageModel = MessageModel.fromEntity(message);

      // Gửi lên Firebase
      await remoteDataSource.sendMessage(messageModel);

      // Cache vào local storage (để có thể xem offline)
      await localDataSource.cacheMessage(messageModel);

      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException {
      // Nếu cache fail, vẫn return success vì message đã gửi lên server
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Stream<Either<Failure, List<MessageEntity>>> getMessages(String chatId) {
    try {
      // Lắng nghe real-time stream từ Firebase
      return remoteDataSource
          .getMessages(chatId)
          .map((messageModels) {
            // Cache messages vào local storage
            _cacheMessagesInBackground(messageModels);

            // Convert List<MessageModel> → List<MessageEntity>
            final entities =
                messageModels.map((model) => model as MessageEntity).toList();

            return Right<Failure, List<MessageEntity>>(entities);
          })
          .handleError((error) {
            // Nếu có lỗi từ stream, emit Failure
            if (error is ServerException) {
              return Left<Failure, List<MessageEntity>>(
                ServerFailure(error.message),
              );
            }
            return Left<Failure, List<MessageEntity>>(
              ServerFailure('Stream error: $error'),
            );
          });
    } catch (e) {
      // Nếu không thể setup stream, return stream với error
      return Stream.value(
        Left(ServerFailure('Failed to setup message stream: $e')),
      );
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(String messageId) async {
    try {
      // Update trên Firebase
      await remoteDataSource.markAsRead(messageId);

      // Note: Cache update for markAsRead is handled by the stream
      // when Firebase updates propagate back

      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> getCachedMessages(
    String chatId,
  ) async {
    try {
      // Lấy messages từ cache
      final messageModels = await localDataSource.getCachedMessages(chatId);

      // Convert List<MessageModel> → List<MessageEntity>
      final entities =
          messageModels.map((model) => model as MessageEntity).toList();

      return Right(entities);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMessage(String messageId) async {
    try {
      // Xóa trên Firebase
      await remoteDataSource.deleteMessage(messageId);

      // Note: Cache deletion is handled by the stream
      // when Firebase deletion propagates back

      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> updateMessage(MessageEntity message) async {
    try {
      // Convert Entity → Model
      final messageModel = MessageModel.fromEntity(message);

      // Update trên Firebase
      await remoteDataSource.updateMessage(messageModel);

      // Update trong cache
      try {
        await localDataSource.cacheMessage(messageModel);
      } catch (e) {
        // Ignore cache errors
      }

      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  /// Helper: Cache messages trong background (không block main flow)
  ///
  /// Chạy async mà không await để không làm chậm stream
  void _cacheMessagesInBackground(List<MessageModel> messages) {
    // Fire and forget - không await
    localDataSource.cacheMessages(messages).catchError((error) {
      // Silently ignore cache errors
      // `TODO: Add proper logging in production`
    });
  }
}
