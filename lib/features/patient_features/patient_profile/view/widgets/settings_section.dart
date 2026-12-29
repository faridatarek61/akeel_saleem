import 'package:akel_saleem/features/patient_features/patient_profile/view/widgets/profile_tile.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';



import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SettingsSection extends StatelessWidget {
  final bool notificationsEnabled;
  final ValueChanged<bool>? onNotificationsChanged;
  final VoidCallback? onLanguageTap;
  final VoidCallback? onAvailabilityTap;

  const SettingsSection({
    super.key,
    required this.notificationsEnabled,
    this.onNotificationsChanged,
    this.onLanguageTap,
    this.onAvailabilityTap,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [

          if (onAvailabilityTap != null) ...[
            ProfileTile(
              icon: Icons.access_time_rounded,
              title: 'profile.availability'.tr(),
              onTap: onAvailabilityTap,
            ),
            const Divider(height: 1),
          ],
          ProfileTile(
            icon: Icons.notifications_none_rounded,
            title: 'profile.notifications'.tr(),
            trailing: Switch(
              value: notificationsEnabled,
              onChanged: onNotificationsChanged,
              activeColor: ColorManager.whiteFF,
              activeTrackColor: ColorManager.primary,
            ),
          ),
          const Divider(height: 1),
          ProfileTile(
            icon: Icons.language,
            title: 'profile.language'.tr(),
            onTap: onLanguageTap,
          ),
        ],
      ),
    );
  }
}