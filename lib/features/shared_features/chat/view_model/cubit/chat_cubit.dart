import 'dart:async';

import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_repository.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

String buildChatId(String uidA, String uidB) {
  final ids = [uidA, uidB]..sort();
  return ids.join('_');
}

@injectable
class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _repo;
  StreamSubscription<List<MessageModel>>? _sub;
  String? _chatId;
  List<MessageModel> _lastMessages = const [];

  ChatCubit(this._repo) : super(const ChatInitial());

  String? get currentUserId => _repo.getCurrentUserId();
  String? get currentUserEmail => _repo.getCurrentUser();
  List<MessageModel> get lastMessages => _lastMessages;

  void getMessages(String chatId) {
    _chatId = chatId;
    safeEmit(const ChatLoading());
    _sub?.cancel();
    _sub = _repo.getMessages(chatId).listen(
      (messages) {
        _lastMessages = messages;
        safeEmit(ChatLoaded(messages));
      },
      onError: (_) {
        safeEmit(ChatError('failedLoadMessages'.tr()));
      },
    );
  }

  Future<void> sendMessage(
    String text, {
    String? senderId,
    String? receiverFcmToken,
    String? senderName,
  }) async {
    final chatId = _chatId;
    if (chatId == null || chatId.isEmpty) return;

    final result = await _repo.sendMessage(
      chatId,
      text,
      senderId: senderId,
      receiverFcmToken: receiverFcmToken,
      senderName: senderName,
    );

    result.fold(
      (failure) => safeEmit(SendMessageError(failure.message)),
      (_) {},
    );
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
