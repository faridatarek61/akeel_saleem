import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';

abstract class ChatRemoteDataSource {
  Stream<List<MessageModel>> getMessages(String chatId);
  Future<void> sendMessage(String chatId, String text, {String? senderId});
  String? getCurrentUser();
  String? getCurrentUserId();
}
