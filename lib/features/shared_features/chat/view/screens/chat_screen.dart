/*import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';
import 'package:akel_saleem/features/shared_features/chat/view/widgets/chat_app_bar.dart';
import 'package:akel_saleem/features/shared_features/chat/view/widgets/chat_bubble.dart';
import 'package:akel_saleem/features/shared_features/chat/view/widgets/chat_input_bar.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_cubit.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_states.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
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
    this.otherName = 'د. ليلى فؤاد',
    this.otherFcmToken,
    this.otherAvatarUrl,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  late final ChatCubit _chatCubit;

  // Demo messages matching the design screenshot
  final List<MessageModel> _demoMessages = [
    MessageModel(
      id: 'demo_1',
      sender: 'patient',
      text: 'مساء الخير دكتور',
      time: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    MessageModel(
      id: 'demo_2',
      sender: 'patient',
      text: 'راجعت التحاليل الجديدة كما طلبت',
      time: DateTime.now().subtract(const Duration(minutes: 14)),
    ),
    MessageModel(
      id: 'demo_3',
      sender: 'doctor',
      text: 'ممتاز، سأراجعها قبل موعدنا مباشرة',
      time: DateTime.now().subtract(const Duration(minutes: 7)),
    ),
    MessageModel(
      id: 'demo_4',
      sender: 'patient',
      text: 'شكراً دكتور، هل أبدأ الجرعة الجديدة اليوم؟',
      time: DateTime.now().subtract(const Duration(minutes: 3)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _chatCubit = getIt<ChatCubit>();
    if (widget.chatId.isNotEmpty && widget.chatId != 'demo') {
      _chatCubit.getMessages(widget.chatId);
    }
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
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final appUser = TokenStorage.user;
    final myEmail = _chatCubit.currentUserEmail ?? appUser?.email ?? 'me';
    final myUid =
        widget.myUid ?? _chatCubit.currentUserId ?? appUser?.uid ?? 'me';
    final myName = appUser?.fullName ?? myEmail;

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
                          content: Text(state.failure),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    List<MessageModel> messages = [];

                    if (widget.chatId == 'demo') {
                      messages = _demoMessages;
                    } else if (state is ChatLoaded) {
                      messages = state.messages;
                      if (messages.isEmpty) {
                        messages = _demoMessages;
                      }
                    } else if (state is ChatLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.primary,
                        ),
                      );
                    } else if (state is ChatError) {
                      // Fallback to demo messages if Firestore is not yet configured
                      messages = _demoMessages;
                    } else {
                      messages = _demoMessages;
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
                        // In demo mode: 'doctor' is me if current view is doctor, or incoming
                        final isMe =
                            widget.chatId == 'demo' || messages == _demoMessages
                            ? msg.sender == 'doctor'
                            : (msg.isSentBy(myEmail) || msg.isSentBy(myUid));

                        return ChatBubble(message: msg, isMe: isMe);
                      },
                    );
                  },
                ),
              ),
              BlocBuilder<ChatCubit, ChatState>(
                builder: (context, state) {
                  return ChatInputBar(
                    isSending: state is SendMessageLoading,
                    onSend: (text) {
                      if (widget.chatId == 'demo' || widget.chatId.isEmpty) {
                        setState(() {
                          _demoMessages.add(
                            MessageModel(
                              id: DateTime.now().millisecondsSinceEpoch
                                  .toString(),
                              sender: 'doctor',
                              text: text,
                              time: DateTime.now(),
                            ),
                          );
                        });
                        _scrollToBottom();
                      } else {
                        _chatCubit.sendMessage(
                          chatId: widget.chatId,
                          text: text,
                          receiverFcmToken: widget.otherFcmToken,
                          receiverName: widget.otherName,
                          senderName: myName,
                        );
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/
