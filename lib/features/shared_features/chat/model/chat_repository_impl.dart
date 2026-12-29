import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/core/notification/messaging_config.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_remote_data_source.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_repository.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';
import 'package:either_dart/either.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<MessageModel>> getMessages(String chatId) {
    return remoteDataSource.getMessages(chatId);
  }

  @override
  Future<Either<Failure, void>> sendMessage(
    String chatId,
    String text, {
    String? senderId,
    String? receiverFcmToken,
    String? senderName,
  }) =>
      handleFailure(() async {
        await remoteDataSource.sendMessage(chatId, text, senderId: senderId);

        if (receiverFcmToken != null && receiverFcmToken.trim().isNotEmpty) {
          final myId = senderId ?? remoteDataSource.getCurrentUserId() ?? '';
          final myEmail = remoteDataSource.getCurrentUser() ?? '';
          await sendNotification(
            token: receiverFcmToken,
            title: senderName ?? (myEmail.isNotEmpty ? myEmail.split('@').first : 'newMessage'.tr()),
            body: text,
            data: {
              'chatId': chatId,
              'otherUid': myId,
              'otherName': senderName ?? myEmail,
              'type': 'chat',
            },
          );
        }
      });

  @override
  String? getCurrentUser() => remoteDataSource.getCurrentUser();

  @override
  String? getCurrentUserId() => remoteDataSource.getCurrentUserId();
}
