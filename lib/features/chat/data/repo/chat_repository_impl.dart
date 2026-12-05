import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/domain/repo/auth_repository.dart';
import '../../domain/entities/chat_conversation.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/repo/chat_repository.dart';
import '../data_sources/remote/chat_remote_data_source.dart';

@Injectable(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remote;
  final AuthRepository _auth;

  ChatRepositoryImpl(this._remote, this._auth);

  @override
  Future<ApiResult<List<AppUser>>> getRecipients() {
    final userId = _auth.currentUser?.uid;
    if (userId == null) {
      return Future.value(
        const ApiResult.failure(
          ApiErrorModel(code: 'unauthorized', message: 'Not signed in'),
        ),
      );
    }
    return _remote.getRecipients(userId);
  }

  @override
  Stream<List<ChatConversation>> watchConversations(String userId) =>
      _remote.watchConversations(userId);

  @override
  Future<ApiResult<ChatConversation>> createConversation(AppUser recipient) {
    final current = _auth.currentUser;
    if (current == null) {
      return Future.value(
        const ApiResult.failure(
          ApiErrorModel(code: 'unauthorized', message: 'Not signed in'),
        ),
      );
    }
    return _remote.createConversation(current, recipient);
  }

  @override
  Stream<List<ChatMessage>> watchMessages(String conversationId) =>
      _remote.watchMessages(conversationId);

  @override
  Future<ApiResult<void>> sendEncryptedMessage({
    required String conversationId,
    required String recipientId,
    required String ciphertext,
  }) {
    final senderId = _auth.currentUser?.uid;
    if (senderId == null) {
      return Future.value(
        const ApiResult.failure(
          ApiErrorModel(code: 'unauthorized', message: 'Not signed in'),
        ),
      );
    }
    return _remote.sendEncryptedMessage(
      conversationId: conversationId,
      senderId: senderId,
      recipientId: recipientId,
      ciphertext: ciphertext,
    );
  }
}
