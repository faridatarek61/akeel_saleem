import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? color;
  final Color? iconBackground;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.trailing,
    this.color,
    this.iconBackground,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: iconBackground ?? const Color(0xFFF6E9F0),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 25, color: color ??  ColorManager.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.font16W700black1A(
                  color: color ?? Colors.black,
                ),
              ),
            ),
            trailing ??
                Transform.flip(
                  flipX: Directionality.of(context) == TextDirection.ltr,
                  child: const Icon(
                    Icons.chevron_right,
                    size: 25,
                    color: Colors.grey,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}