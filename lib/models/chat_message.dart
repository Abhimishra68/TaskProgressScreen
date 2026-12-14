class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.text,
    required this.timestamp,
    this.linkedTaskId,
  });

  final String id;
  final String senderId;
  final String text;
  final DateTime timestamp;
  final String? linkedTaskId;
}
