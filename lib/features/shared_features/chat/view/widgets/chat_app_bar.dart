import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? avatarUrl;
  final VoidCallback? onBack;

  const ChatAppBar({
    super.key,
    required this.title,
    this.avatarUrl,
    this.onBack,
  });

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final hasAvatar = avatarUrl != null && avatarUrl!.trim().isNotEmpty;

    return SafeArea(
      bottom: false,
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            InkWell(
              onTap: onBack ?? () => Navigator.maybePop(context),
              borderRadius: BorderRadius.circular(22),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorManager.whiteFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back,
                    color: ColorManager.black1A,
                    size: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 20,
              backgroundColor: ColorManager.linear3,
              backgroundImage: hasAvatar
                  ? (avatarUrl!.startsWith('http')
                      ? NetworkImage(avatarUrl!)
                      : AssetImage(avatarUrl!) as ImageProvider)
                  : null,
              onBackgroundImageError: hasAvatar ? (_, _) {} : null,
              child: hasAvatar
                  ? null
                  : const Icon(
                      Icons.person,
                      color: ColorManager.primary,
                      size: 22,
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Ping AR + LT',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.black1A,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
