import 'package:akel_saleem/core/hanell_error/exceptions.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_remote_data_source.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_user_model.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ChatRemoteDataSource)
class ChatFirebaseDataSource implements ChatRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  ChatFirebaseDataSource(this._firestore, this._auth);

  CollectionReference<Map<String, dynamic>> _messages(String chatId) =>
      _firestore.collection('chats').doc(chatId).collection('messages');

  @override
  Stream<List<MessageModel>> getMessages(String chatId) {
    return _messages(chatId)
        .orderBy('time')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map(MessageModel.fromDocument).toList(),
        );
  }

  @override
  Future<void> sendMessage(String chatId, String text) async {
    String? email = _auth.currentUser?.email;
    if (email == null || email.isEmpty) {
      final appUser = TokenStorage.user;
      if (appUser != null && appUser.email.isNotEmpty) {
        email = appUser.email;
      } else if (_auth.currentUser?.uid != null) {
        email = _auth.currentUser!.uid;
      }
    }

    if (email == null) {
      throw const ServerException('المستخدم غير مسجل الدخول');
    }

    try {
      await _messages(chatId).add({
        'sender': email,
        'text': text,
        'time': FieldValue.serverTimestamp(),
      });
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'فشل إرسال الرسالة');
    }
  }

  @override
  Stream<List<ChatUserModel>> getUsers() {
    final myUid = _auth.currentUser?.uid ?? TokenStorage.user?.uid;
    return _firestore
        .collection('users')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .where((d) => d.id != myUid)
              .map(ChatUserModel.fromDocument)
              .toList(),
        );
  }

  @override
  Future<void> saveCurrentUser() async {
    final user = _auth.currentUser;
    final appUser = TokenStorage.user;

    if (user == null && appUser == null) {
      throw const ServerException('المستخدم غير مسجل الدخول');
    }

    final uid = user?.uid ?? appUser?.uid ?? 'unknown_user';
    final email = user?.email ?? appUser?.email ?? '';
    final displayName =
        user?.displayName?.trim() ?? appUser?.fullName.trim() ?? '';

    String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
    } catch (_) {}

    try {
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'email': email,
        'name': displayName.isNotEmpty
            ? displayName
            : (email.isNotEmpty ? email : 'مجهول'),
        'fcmToken': ?fcmToken,
      }, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'فشل حفظ بيانات المستخدم');
    }
  }

  @override
  String? getCurrentUser() =>
      _auth.currentUser?.email ?? TokenStorage.user?.email;

  @override
  String? getCurrentUserId() =>
      _auth.currentUser?.uid ?? TokenStorage.user?.uid;

  @override
  Future<void> signOut() => _auth.signOut();
}
