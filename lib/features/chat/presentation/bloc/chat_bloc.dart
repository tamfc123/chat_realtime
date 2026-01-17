import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/usecases/get_messages_usecase.dart';
import '../../domain/usecases/send_message_usecase.dart';
import 'chat_event.dart';
import 'chat_state.dart';

/// ChatBloc - Business Logic Component cho Chat Feature
///
/// Responsibilities:
/// - Lắng nghe ChatEvents từ UI
/// - Gọi UseCases để thực hiện business logic
/// - Emit ChatStates để update UI
///
/// Pattern: Event → UseCase → State
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  /// UseCase: Lấy messages (Stream-based)
  final GetMessagesUseCase getMessagesUseCase;

  /// UseCase: Gửi message
  final SendMessageUseCase sendMessageUseCase;

  /// Stream subscription cho messages
  StreamSubscription? _messagesSubscription;

  /// Constructor - Dependency Injection
  ChatBloc({required this.getMessagesUseCase, required this.sendMessageUseCase})
    : super(const ChatInitial()) {
    // Register event handlers
    on<LoadMessagesEvent>(_onLoadMessages);
    on<SendMessageEvent>(_onSendMessage);
    on<MarkAsReadEvent>(_onMarkAsRead);
    on<LoadCachedMessagesEvent>(_onLoadCachedMessages);
    on<DeleteMessageEvent>(_onDeleteMessage);
    on<UpdateMessageEvent>(_onUpdateMessage);
  }

  /// Event Handler: Load Messages
  ///
  /// Flow:
  /// 1. Emit ChatLoading
  /// 2. Call GetMessagesUseCase (returns Stream)
  /// 3. Use await emit.forEach for proper stream handling
  /// 4. Emit ChatLoaded khi có messages
  /// 5. Emit ChatError nếu có lỗi
  Future<void> _onLoadMessages(
    LoadMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    // Emit loading state
    emit(const ChatLoading());

    // Cancel previous subscription nếu có
    await _messagesSubscription?.cancel();

    // Use await emit.forEach - this is the CORRECT way for real-time streams
    // The await ensures the stream stays active and keeps emitting
    await emit.forEach<Either<Failure, List<MessageEntity>>>(
      getMessagesUseCase(event.chatId),
      onData: (either) {
        return either.fold(
          // Left: Failure
          (failure) {
            return ChatError(message: failure.message);
          },
          // Right: Success
          (messages) {
            if (messages.isEmpty) {
              return ChatEmpty(chatId: event.chatId);
            } else {
              return ChatLoaded(messages: messages, chatId: event.chatId);
            }
          },
        );
      },
    );
  }

  /// Event Handler: Send Message
  ///
  /// Flow:
  /// 1. Emit ChatSending (giữ messages hiện tại)
  /// 2. Call SendMessageUseCase
  /// 3. Không emit gì - để stream tự update
  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    // Giữ messages hiện tại nếu có
    final currentState = state;
    if (currentState is ChatLoaded) {
      emit(
        ChatSending(
          messages: currentState.messages,
          chatId: currentState.chatId,
        ),
      );
    }

    // Gửi message
    final result = await sendMessageUseCase(
      SendMessageParams(message: event.message),
    );

    result.fold(
      // Left: Failure
      (failure) {
        emit(ChatError(message: failure.message));
      },
      // Right: Success
      (_) {
        // KHÔNG emit gì cả!
        // Firebase stream sẽ tự động emit state mới với message vừa gửi
        // Nếu emit lại currentState, message sẽ biến mất!
      },
    );
  }

  /// Event Handler: Mark As Read
  ///
  /// Note: Chỉ update trên Firebase
  /// Stream sẽ tự động update UI khi Firebase propagates
  Future<void> _onMarkAsRead(
    MarkAsReadEvent event,
    Emitter<ChatState> emit,
  ) async {
    // `TODO: Implement markAsRead UseCase`
    // For now, do nothing - will be implemented later
  }

  /// Event Handler: Load Cached Messages (Offline)
  ///
  /// Flow:
  /// 1. Emit ChatLoading
  /// 2. Call GetCachedMessagesUseCase
  /// 3. Emit ChatOffline với cached messages
  Future<void> _onLoadCachedMessages(
    LoadCachedMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatLoading());

    // `TODO: Implement getCachedMessages UseCase`
    // For now, emit empty
    emit(ChatEmpty(chatId: event.chatId));
  }

  /// Event Handler: Delete Message
  ///
  /// Note: Stream sẽ tự động update UI khi Firebase propagates
  Future<void> _onDeleteMessage(
    DeleteMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    // `TODO: Implement deleteMessage UseCase`
    // For now, do nothing
  }

  /// Event Handler: Update Message
  ///
  /// Note: Stream sẽ tự động update UI khi Firebase propagates
  Future<void> _onUpdateMessage(
    UpdateMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    // `TODO: Implement updateMessage UseCase`
    // For now, do nothing
  }

  /// Cleanup: Cancel stream subscription khi Bloc bị dispose
  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}
