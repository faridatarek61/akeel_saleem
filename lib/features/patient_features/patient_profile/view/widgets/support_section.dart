import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:flutter/material.dart';
import 'profile_tile.dart';


import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SupportSection extends StatelessWidget {
  final VoidCallback? onHelp;
  final VoidCallback? onAbout;
  final VoidCallback? onContact;

  const SupportSection({
    super.key,
    this.onHelp,
    this.onAbout,
    this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          ProfileTile(
            icon: Icons.help_outline,
            title: 'profile.help'.tr(),
            onTap: onHelp,
          ),
          const Divider(height: 1),
          ProfileTile(
            icon: Icons.info_outline,
            title: 'profile.about_app'.tr(),
            onTap: onAbout,
          ),
          const Divider(height: 1),
          ProfileTile(
            icon: Icons.mail_outline,
            title: 'profile.contact_us'.tr(),
            onTap: onContact,
          ),
        ],
      ),
    );
  }
}