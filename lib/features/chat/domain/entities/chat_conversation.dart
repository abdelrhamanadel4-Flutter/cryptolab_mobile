class ChatConversation {
  final String id;
  final List<String> memberIds;
  final Map<String, String> memberNames;
  final DateTime? updatedAt;

  const ChatConversation({
    required this.id,
    required this.memberIds,
    required this.memberNames,
    this.updatedAt,
  });
}
