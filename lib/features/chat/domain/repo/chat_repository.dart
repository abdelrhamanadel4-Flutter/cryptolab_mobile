import '../../../../core/networking/api_result.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../entities/chat_conversation.dart';
import '../entities/chat_message.dart';

abstract class ChatRepository {
  Future<ApiResult<List<AppUser>>> getRecipients();

  Stream<List<ChatConversation>> watchConversations(String userId);

  Future<ApiResult<ChatConversation>> createConversation(AppUser recipient);

  Stream<List<ChatMessage>> watchMessages(String conversationId);

  Future<ApiResult<void>> sendEncryptedMessage({
    required String conversationId,
    required String recipientId,
    required String ciphertext,
  });
}
