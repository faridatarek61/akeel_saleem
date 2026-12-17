import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';

class ContactActionsRow extends StatelessWidget {
  final VoidCallback? onChat;
  final VoidCallback? onCall;
  final VoidCallback? onVideo;

  const ContactActionsRow({super.key, this.onChat, this.onCall, this.onVideo});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ContactTile(
            icon: Icons.chat_bubble_outline,
            label: context.tr('contactChat'),
            onTap: onChat,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ContactTile(
            icon: Icons.phone_outlined,
            label: context.tr('contactCall'),
            onTap: onCall,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ContactTile(
            icon: Icons.videocam_outlined,
            label: context.tr('contactVideo'),
            onTap: onVideo,
          ),
        ),
      ],
    );
  }
}

class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _ContactTile({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SectionCard(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: ColorManager.binkF8,
              child: Icon(icon, color: ColorManager.primary),
            ),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 13)),
          ],
        ),
      ),
    );
  }
}