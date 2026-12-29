import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';
import 'package:either_dart/either.dart';

abstract class ChatRepository {
  Stream<List<MessageModel>> getMessages(String chatId);
  Future<Either<Failure, void>> sendMessage(
    String chatId,
    String text, {
    String? senderId,
    String? receiverFcmToken,
    String? senderName,
  });
  String? getCurrentUser();
  String? getCurrentUserId();
}
