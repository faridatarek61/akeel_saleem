import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/shared_features/chat/view/widgets/chat_app_bar.dart';
import 'package:akel_saleem/features/shared_features/chat/view/widgets/chat_bubble.dart';
import 'package:akel_saleem/features/shared_features/chat/view/widgets/chat_input_bar.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_cubit.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_states.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String? myUid;
  final String? otherUid;
  final String otherName;
  final String? otherFcmToken;
  final String? otherAvatarUrl;

  const ChatScreen({
    super.key,
    required this.chatId,
    this.myUid,
    this.otherUid,
    required this.otherName,
    this.otherFcmToken,
    this.otherAvatarUrl,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ChatCubit _chatCubit;

  @override
  void initState() {
    super.initState();
    _chatCubit = getIt<ChatCubit>();
    _chatCubit.getMessages(widget.chatId);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _chatCubit.close();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final appUser = TokenStorage.user;
    final myEmail = _chatCubit.currentUserEmail ?? appUser?.email ?? '';
    final myUid =
        widget.myUid ?? _chatCubit.currentUserId ?? appUser?.uid ?? 'doctor';
    final myName =
        (appUser?.fullName.isNotEmpty == true) ? appUser!.fullName : myEmail;

    return BlocProvider.value(
      value: _chatCubit,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              ColorManager.linear3,
              ColorManager.linear2,
              ColorManager.linear1,
            ],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: ChatAppBar(
            title: widget.otherName,
            avatarUrl: widget.otherAvatarUrl,
          ),
          body: Column(
            children: [
              Expanded(
                child: BlocConsumer<ChatCubit, ChatState>(
                  listener: (context, state) {
                    if (state is ChatLoaded) {
                      _scrollToBottom();
                    } else if (state is SendMessageError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: ColorManager.primary,
                          content: Text(state.message),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is ChatLoading && _chatCubit.lastMessages.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.primary,
                        ),
                      );
                    }

                    if (state is ChatError && _chatCubit.lastMessages.isEmpty) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(
                            fontFamily: 'Ping AR + LT',
                            fontSize: 14,
                            color: ColorManager.gray66,
                          ),
                        ),
                      );
                    }

                    final messages = state is ChatLoaded
                        ? state.messages
                        : _chatCubit.lastMessages;

                    if (messages.isEmpty) {
                      return Center(
                        child: Text(
                          context.tr('startChatNow'),
                          style: const TextStyle(
                            fontFamily: 'Ping AR + LT',
                            fontSize: 14,
                            color: ColorManager.gray66,
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        final isMe =
                            msg.isSentBy(myUid) || msg.isSentBy(myEmail);
                        return ChatBubble(message: msg, isMe: isMe);
                      },
                    );
                  },
                ),
              ),
              ChatInputBar(
                onSend: (text) {
                  _chatCubit.sendMessage(
                    text,
                    senderId: myUid,
                    receiverFcmToken: widget.otherFcmToken,
                    senderName: myName,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
