import 'package:akel_saleem/features/shared_features/notification/view/screens/notification_screen.dart';
import 'package:akel_saleem/utils/custom_widgets/glass_container.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class NotificationBellButton extends StatelessWidget {
  const NotificationBellButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const NotificationsScreen()),
      ),
      child: ValueListenableBuilder<int>(
        valueListenable: unreadNotificationsCount,
        builder: (context, unreadCount, _) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              const GlassContainer(
                width: 48,
                height: 48,
                borderRadius: 24,
                child: Icon(
                  Icons.notifications_none,
                  color: ColorManager.whiteFF,
                  size: 30,
                ),
              ),
              if (unreadCount > 0)
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    width: 11,
                    height: 11,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ColorManager.whiteFF,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
