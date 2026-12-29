import 'package:akel_saleem/core/hanell_error/exceptions.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_remote_data_source.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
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
  Future<void> sendMessage(
    String chatId,
    String text, {
    String? senderId,
  }) async {
    final sender = (senderId != null && senderId.isNotEmpty)
        ? senderId
        : (getCurrentUserId() ?? getCurrentUser() ?? 'doctor');

    try {
      await _messages(chatId).add({
        'sender': sender,
        'text': text,
        'time': FieldValue.serverTimestamp(),
      });
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'failedSendMessage'.tr());
    }
  }

  @override
  String? getCurrentUser() =>
      _auth.currentUser?.email ?? TokenStorage.user?.email;

  @override
  String? getCurrentUserId() =>
      _auth.currentUser?.uid ?? TokenStorage.user?.uid;
}
