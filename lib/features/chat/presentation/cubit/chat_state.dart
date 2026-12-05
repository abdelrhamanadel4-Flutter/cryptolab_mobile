import '../../../../core/networking/api_error_model.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/chat_conversation.dart';
import '../../domain/entities/chat_message.dart';

enum ChatStatus { idle, loading, ready, error }

class ChatState {
  final ChatStatus status;
  final List<ChatConversation> conversations;
  final List<AppUser> recipients;
  final ChatConversation? conversation;
  final List<ChatMessage> messages;
  final String? chatKey;
  final bool isSending;
  final ApiErrorModel? error;

  const ChatState({
    this.status = ChatStatus.idle,
    this.conversations = const [],
    this.recipients = const [],
    this.conversation,
    this.messages = const [],
    this.chatKey,
    this.isSending = false,
    this.error,
  });

  ChatState copyWith({
    ChatStatus? status,
    List<ChatConversation>? conversations,
    List<AppUser>? recipients,
    ChatConversation? conversation,
    List<ChatMessage>? messages,
    String? chatKey,
    bool? isSending,
    ApiErrorModel? error,
    bool clearError = false,
    bool clearConversation = false,
    bool clearChatKey = false,
  }) => ChatState(
    status: status ?? this.status,
    conversations: conversations ?? this.conversations,
    recipients: recipients ?? this.recipients,
    conversation: clearConversation
        ? null
        : (conversation ?? this.conversation),
    messages: messages ?? this.messages,
    chatKey: clearChatKey ? null : (chatKey ?? this.chatKey),
    isSending: isSending ?? this.isSending,
    error: clearError ? null : (error ?? this.error),
  );
}
