import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/core/notification/messaging_config.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_remote_data_source.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_repository.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_user_model.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';
import 'package:either_dart/either.dart';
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
    String? receiverFcmToken,
    String? receiverName,
    String? senderName,
  }) =>
      handleFailure(() async {
        await remoteDataSource.sendMessage(chatId, text);

        if (receiverFcmToken != null && receiverFcmToken.trim().isNotEmpty) {
          final myId = remoteDataSource.getCurrentUserId() ?? '';
          final myEmail = remoteDataSource.getCurrentUser() ?? '';
          await sendNotification(
            token: receiverFcmToken,
            title: senderName ?? myEmail.split('@').first,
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
  Stream<List<ChatUserModel>> getUsers() {
    return remoteDataSource.getUsers();
  }

  @override
  Future<Either<Failure, void>> saveCurrentUser() =>
      handleFailure(() => remoteDataSource.saveCurrentUser());

  @override
  String? getCurrentUser() => remoteDataSource.getCurrentUser();

  @override
  String? getCurrentUserId() => remoteDataSource.getCurrentUserId();

  @override
  Future<void> signOut() => remoteDataSource.signOut();
}
