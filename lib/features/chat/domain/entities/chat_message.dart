class ChatMessage {
  final String id;
  final String senderId;
  final String recipientId;
  final String ciphertext;
  final DateTime? createdAt;
  final String status;

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.recipientId,
    required this.ciphertext,
    required this.createdAt,
    required this.status,
  });
}
