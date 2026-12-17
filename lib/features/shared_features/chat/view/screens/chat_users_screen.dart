/*import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/shared_features/chat/model/chat_user_model.dart';
import 'package:akel_saleem/features/shared_features/chat/view/screens/chat_screen.dart';
import 'package:akel_saleem/features/shared_features/chat/view/widgets/chat_user_tile.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_users_cubit.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_users_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_appBar.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatUsersScreen extends StatefulWidget {
  const ChatUsersScreen({super.key});

  @override
  State<ChatUsersScreen> createState() => _ChatUsersScreenState();
}

class _ChatUsersScreenState extends State<ChatUsersScreen> {
  late final ChatUsersCubit _usersCubit;

  @override
  void initState() {
    super.initState();
    _usersCubit = getIt<ChatUsersCubit>();
    _usersCubit.saveCurrentUser();
    _usersCubit.getUsers();
  }

  @override
  void dispose() {
    _usersCubit.close();
    super.dispose();
  }

  String _generateChatId(String uid1, String uid2) {
    return uid1.compareTo(uid2) < 0 ? '${uid1}_$uid2' : '${uid2}_$uid1';
  }

  @override
  Widget build(BuildContext context) {
    final appUser = TokenStorage.user;
    final myUid = appUser?.uid ?? 'my_uid';

    return BlocProvider.value(
      value: _usersCubit,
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
          appBar: const CustomAppBar(
            title: Text(
              'المحادثات',
              style: TextStyle(
                fontFamily: 'Ping AR + LT',
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: ColorManager.black1A,
              ),
            ),
          ),
          body: BlocBuilder<ChatUsersCubit, ChatUsersState>(
            builder: (context, state) {
              if (state is ChatUsersLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: ColorManager.primary,
                  ),
                );
              }

              List<ChatUserModel> users = [];
              if (state is ChatUsersLoaded) {
                users = state.users;
              }

              // If list is empty, provide default demo contact
              if (users.isEmpty) {
                users = [
                  const ChatUserModel(
                    uid: 'demo_doctor_1',
                    email: 'doctor@akelsaleem.com',
                    name: 'د. ليلى فؤاد',
                  ),
                ];
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ChatUserTile(
                    user: user,
                    onTap: () {
                      final chatId = user.uid.startsWith('demo')
                          ? 'demo'
                          : _generateChatId(myUid, user.uid);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatScreen(
                            chatId: chatId,
                            myUid: myUid,
                            otherUid: user.uid,
                            otherName: user.name,
                            otherFcmToken: user.fcmToken,
                            otherAvatarUrl: user.avatarUrl,
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}*/
