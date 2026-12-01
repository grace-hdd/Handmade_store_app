import 'package:cloud_firestore/cloud_firestore.dart';

/// A message in the live community chat.
class ChatMessage {
  final String id;
  final String text;
  final String senderName;
  final String senderId;
  final DateTime createdAt;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.senderName,
    required this.senderId,
    required this.createdAt,
  });

  factory ChatMessage.fromMap(String id, Map<String, dynamic> map) {
    final created = map['createdAt'];
    return ChatMessage(
      id: id,
      text: map['text'] as String? ?? '',
      senderName: map['senderName'] as String? ?? 'Unknown',
      senderId: map['senderId'] as String? ?? '',
      createdAt: created is Timestamp
          ? created.toDate()
          : (created is DateTime ? created : DateTime.now()),
    );
  }

  Map<String, dynamic> toMap() => {
        'text': text,
        'senderName': senderName,
        'senderId': senderId,
        'createdAt': createdAt,
      };
}
