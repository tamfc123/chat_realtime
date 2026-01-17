import 'package:chat_realtime/features/chat/domain/repositories/chat_repository.dart';
import 'package:chat_realtime/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:chat_realtime/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:chat_realtime/features/chat/domain/usecases/get_messages_usecase.dart';
import 'package:chat_realtime/features/chat/domain/usecases/send_message_usecase.dart';
import 'package:mockito/annotations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

/// Test Helper - Mock Generation Configuration
///
/// Sử dụng Mockito để generate mock classes cho testing
///
/// Cách sử dụng:
/// 1. Thêm class cần mock vào @GenerateMocks
/// 2. Chạy: flutter pub run build_runner build --delete-conflicting-outputs
/// 3. File test_helper.mocks.dart sẽ được tạo tự động
///
/// Mock classes được generate:
/// - MockChatRepository: Mock cho ChatRepository interface
/// - MockChatRemoteDataSource: Mock cho Firebase data source
/// - MockChatLocalDataSource: Mock cho Hive data source
/// - MockGetMessagesUseCase: Mock cho GetMessages UseCase
/// - MockSendMessageUseCase: Mock cho SendMessage UseCase
/// - MockFirebaseFirestore: Mock cho Firestore instance
/// - MockBox: Mock cho Hive Box
@GenerateMocks([
  ChatRepository,
  ChatRemoteDataSource,
  ChatLocalDataSource,
  GetMessagesUseCase,
  SendMessageUseCase,
  FirebaseFirestore,
  Box,
])
void main() {
  // This file is used for mock generation only
  // Run: flutter pub run build_runner build --delete-conflicting-outputs
}
