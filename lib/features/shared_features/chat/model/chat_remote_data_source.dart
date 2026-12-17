import 'package:akel_saleem/features/shared_features/chat/model/chat_user_model.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';

abstract class ChatRemoteDataSource {
  Stream<List<MessageModel>> getMessages(String chatId);
  Future<void> sendMessage(String chatId, String text);
  Stream<List<ChatUserModel>> getUsers();
  Future<void> saveCurrentUser();
  String? getCurrentUser();
  String? getCurrentUserId();
  Future<void> signOut();
}
