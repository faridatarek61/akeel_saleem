import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:flutter/material.dart';
import 'profile_tile.dart';


import 'package:easy_localization/easy_localization.dart';

class AccountSection extends StatelessWidget {
  final VoidCallback? onEditProfile;
  final VoidCallback? onTests;
  final VoidCallback? onPrescriptions;
  final VoidCallback? onWallet;

  const AccountSection({
    super.key,
    this.onEditProfile,
    this.onTests,
    this.onPrescriptions,
    this.onWallet,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          ProfileTile(
            icon: Icons.person_outline,
            title: 'profile.edit_profile'.tr(),
            onTap: onEditProfile,
          ),
          const Divider(height: 1),
          ProfileTile(
            icon: Icons.checklist_rounded,
            title: 'profile.psych_tests'.tr(),
            onTap: onTests,
          ),
          const Divider(height: 1),
          ProfileTile(
            icon: Icons.receipt_long_outlined,
            title: 'profile.prescriptions'.tr(),
            onTap: onPrescriptions,
          ),
          const Divider(height: 1),
          ProfileTile(
            icon: Icons.account_balance_wallet_outlined,
            title: 'profile.wallet'.tr(),
            onTap: onWallet,
          ),
        ],
      ),
    );
  }
}