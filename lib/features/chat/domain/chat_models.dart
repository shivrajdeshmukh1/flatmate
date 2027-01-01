enum ConversationStatus {
  pending('Pending request'),
  accepted('Accepted'),
  declined('Declined');

  const ConversationStatus(this.label);
  final String label;
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.body,
    required this.sentAt,
    this.imageUrl,
  });

  final String id;
  final String conversationId;
  final String senderId;
  final String body;
  final DateTime sentAt;
  final String? imageUrl;
}

class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.peerId,
    required this.initiatedByMe,
    required this.status,
    required this.messages,
    this.listingId,
    this.unreadCount = 0,
  });

  final String id;
  final String peerId;
  final bool initiatedByMe;
  final ConversationStatus status;
  final List<ChatMessage> messages;
  final String? listingId;
  final int unreadCount;

  ChatMessage? get lastMessage => messages.isEmpty ? null : messages.last;

  bool get canCall => status == ConversationStatus.accepted;

  ChatConversation copyWith({
    ConversationStatus? status,
    List<ChatMessage>? messages,
    int? unreadCount,
  }) {
    return ChatConversation(
      id: id,
      peerId: peerId,
      initiatedByMe: initiatedByMe,
      status: status ?? this.status,
      messages: messages ?? this.messages,
      listingId: listingId,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}
