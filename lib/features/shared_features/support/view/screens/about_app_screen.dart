import 'package:akel_saleem/features/shared_features/support/view/widgets/info_shared_widgets.dart';
import 'package:akel_saleem/features/shared_features/support/view/widgets/info_text_card.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final desc = context.tr('aboutAppDesc');
    return InfoPageScaffold(
      title: context.tr('profile.about_app'),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Image.asset(
            ImageAssets.logoSplashdark,
            height: 100,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.psychology_outlined,
              size: 80,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 16),
          InfoTextCard(text: desc),
          const SizedBox(height: 12),
          InfoTextCard(text: desc),
          const SizedBox(height: 12),
          InfoTextCard(text: desc),
          const SizedBox(height: 28),
          const SocialMediaSection(),
        ],
      ),
    );
  }
}
