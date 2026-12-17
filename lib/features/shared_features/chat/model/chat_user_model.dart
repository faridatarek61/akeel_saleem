import 'package:cloud_firestore/cloud_firestore.dart';

class ChatUserModel {
  final String uid;
  final String email;
  final String name;
  final String? fcmToken;
  final String? avatarUrl;

  const ChatUserModel({
    required this.uid,
    required this.email,
    required this.name,
    this.fcmToken,
    this.avatarUrl,
  });

  factory ChatUserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return ChatUserModel(
      uid: data['uid'] as String? ?? doc.id,
      email: data['email'] as String? ?? '',
      name: data['name'] as String? ?? 'مستخدم',
      fcmToken: data['fcmToken'] as String?,
      avatarUrl: data['avatarUrl'] as String?,
    );
  }

  factory ChatUserModel.fromJson(Map<String, dynamic> json) {
    return ChatUserModel(
      uid: json['uid'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? 'مستخدم',
      fcmToken: json['fcmToken'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      if (fcmToken != null) 'fcmToken': fcmToken,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
    };
  }
}
