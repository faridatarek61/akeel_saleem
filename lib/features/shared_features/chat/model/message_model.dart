import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String id;
  final String sender;
  final String text;
  final DateTime? time;

  const MessageModel({
    required this.id,
    required this.sender,
    required this.text,
    this.time,
  });

  factory MessageModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final timestamp = data['time'] as Timestamp?;
    return MessageModel(
      id: doc.id,
      sender: data['sender'] as String? ?? '',
      text: data['text'] as String? ?? '',
      time: timestamp?.toDate(),
    );
  }

  factory MessageModel.fromJson(Map<String, dynamic> json, {String id = ''}) {
    DateTime? parsedTime;
    if (json['time'] is Timestamp) {
      parsedTime = (json['time'] as Timestamp).toDate();
    } else if (json['time'] is String) {
      parsedTime = DateTime.tryParse(json['time']);
    }
    return MessageModel(
      id: id,
      sender: json['sender'] as String? ?? '',
      text: json['text'] as String? ?? '',
      time: parsedTime,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'sender': sender,
      'text': text,
      'time': time != null ? Timestamp.fromDate(time!) : FieldValue.serverTimestamp(),
    };
  }

  bool isSentBy(String? userIdentifier) {
    if (userIdentifier == null || userIdentifier.isEmpty) return false;
    return sender.trim().toLowerCase() == userIdentifier.trim().toLowerCase();
  }
}
