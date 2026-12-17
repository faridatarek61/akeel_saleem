import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:flutter/material.dart';
import 'profile_tile.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LogoutSection extends StatelessWidget {
  final VoidCallback? onLogout;

  const LogoutSection({super.key, this.onLogout});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ProfileTile(
        icon: Icons.logout,
        title: 'profile.logout'.tr(),
        color: Colors.red,
        iconBackground: const Color(0xFFFDE8E8),
        onTap: onLogout,
      ),
    );
  }
}