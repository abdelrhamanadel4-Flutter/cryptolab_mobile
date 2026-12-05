import '../../../../../core/networking/api_result.dart';
import '../../../../auth/domain/entities/app_user.dart';
import '../../../domain/entities/chat_conversation.dart';
import '../../../domain/entities/chat_message.dart';

abstract class ChatRemoteDataSource {
  Future<ApiResult<List<AppUser>>> getRecipients(String currentUserId);

  Stream<List<ChatConversation>> watchConversations(String userId);

  Future<ApiResult<ChatConversation>> createConversation(
    AppUser currentUser,
    AppUser recipient,
  );

  Stream<List<ChatMessage>> watchMessages(String conversationId);

  Future<ApiResult<void>> sendEncryptedMessage({
    required String conversationId,
    required String senderId,
    required String recipientId,
    required String ciphertext,
  });
}
