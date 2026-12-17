import 'package:akel_saleem/features/shared_features/chat/model/chat_user_model.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class ChatUserTile extends StatelessWidget {
  final ChatUserModel user;
  final VoidCallback onTap;

  const ChatUserTile({
    super.key,
    required this.user,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: ColorManager.whiteFF,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: onTap,
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: ColorManager.linear3,
          backgroundImage: user.avatarUrl != null && user.avatarUrl!.isNotEmpty
              ? NetworkImage(user.avatarUrl!)
              : null,
          child: user.avatarUrl == null || user.avatarUrl!.isEmpty
              ? const Icon(Icons.person, color: ColorManager.primary, size: 26)
              : null,
        ),
        title: Text(
          user.name.isNotEmpty ? user.name : user.email,
          style: const TextStyle(
            fontFamily: 'Ping AR + LT',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: ColorManager.black1A,
          ),
        ),
        subtitle: Text(
          user.email,
          style: const TextStyle(
            fontFamily: 'Ping AR + LT',
            fontSize: 12,
            color: ColorManager.gray66,
          ),
        ),
        trailing: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorManager.binkF8,
          ),
          child: const Icon(
            Icons.chat_bubble_outline_rounded,
            color: ColorManager.primary,
            size: 18,
          ),
        ),
      ),
    );
  }
}
