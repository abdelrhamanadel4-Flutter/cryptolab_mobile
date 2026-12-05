import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/networking/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/domain/repo/auth_repository.dart';
import '../../domain/entities/chat_conversation.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/repo/chat_repository.dart';
import '../../domain/use_cases/send_chat_message_use_case.dart';
import 'chat_state.dart';

@injectable
class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _repository;
  final AuthRepository _auth;
  final SendChatMessageUseCase _sendMessage;
  StreamSubscription<List<ChatConversation>>? _conversationsSubscription;
  StreamSubscription<List<ChatMessage>>? _messagesSubscription;

  ChatCubit(this._repository, this._auth, this._sendMessage)
    : super(const ChatState());

  Future<void> loadConversations() async {
    final user = _auth.currentUser;
    if (user == null) {
      emit(state.copyWith(status: ChatStatus.error));
      return;
    }
    emit(state.copyWith(status: ChatStatus.loading, clearError: true));
    await _conversationsSubscription?.cancel();
    _conversationsSubscription = _repository
        .watchConversations(user.uid)
        .listen(
          (items) => emit(
            state.copyWith(status: ChatStatus.ready, conversations: items),
          ),
          onError: (Object error) => emit(
            state.copyWith(
              status: ChatStatus.error,
              error: ApiErrorModel(
                code: 'firestore',
                message: error.toString(),
              ),
            ),
          ),
        );
  }

  Future<void> loadRecipients() async {
    emit(state.copyWith(status: ChatStatus.loading, clearError: true));
    final result = await _repository.getRecipients();
    result.when(
      success: (items) =>
          emit(state.copyWith(status: ChatStatus.ready, recipients: items)),
      failure: (error) =>
          emit(state.copyWith(status: ChatStatus.error, error: error)),
    );
  }

  Future<ChatConversation?> createConversation(AppUser recipient) async {
    final result = await _repository.createConversation(recipient);
    return result.when(
      success: (conversation) => conversation,
      failure: (error) {
        emit(state.copyWith(error: error));
        return null;
      },
    );
  }

  Future<void> openConversation(ChatConversation conversation) async {
    await _messagesSubscription?.cancel();
    final key = await SharedPrefHelper.getSecret(
      '${AppConfig.chatKeyStoragePrefix}${conversation.id}',
    );
    emit(
      state.copyWith(
        status: ChatStatus.loading,
        conversation: conversation,
        chatKey: key,
        messages: const [],
        clearError: true,
      ),
    );
    _messagesSubscription = _repository
        .watchMessages(conversation.id)
        .listen(
          (messages) => emit(
            state.copyWith(status: ChatStatus.ready, messages: messages),
          ),
          onError: (Object error) => emit(
            state.copyWith(
              status: ChatStatus.error,
              error: ApiErrorModel(
                code: 'firestore',
                message: error.toString(),
              ),
            ),
          ),
        );
  }

  Future<void> saveChatKey(String key) async {
    final conversation = state.conversation;
    if (conversation == null) return;
    await SharedPrefHelper.setSecret(
      '${AppConfig.chatKeyStoragePrefix}${conversation.id}',
      key,
    );
    emit(state.copyWith(chatKey: key));
  }

  Future<bool> send(String message) async {
    final conversation = state.conversation;
    final key = state.chatKey;
    final currentUser = _auth.currentUser;
    if (conversation == null || key == null || currentUser == null) {
      return false;
    }
    final recipientId = conversation.memberIds.firstWhere(
      (id) => id != currentUser.uid,
      orElse: () => '',
    );
    if (recipientId.isEmpty || message.trim().isEmpty) {
      return false;
    }
    emit(state.copyWith(isSending: true, clearError: true));
    final result = await _sendMessage.invoke(
      conversationId: conversation.id,
      recipientId: recipientId,
      message: message.trim(),
      key: key,
    );
    result.when(
      success: (_) => emit(state.copyWith(isSending: false)),
      failure: (error) => emit(state.copyWith(isSending: false, error: error)),
    );
    return result.when(success: (_) => true, failure: (_) => false);
  }

  @override
  Future<void> close() async {
    await _conversationsSubscription?.cancel();
    await _messagesSubscription?.cancel();
    return super.close();
  }
}
