import 'package:akel_saleem/features/shared_features/support/view/widgets/info_shared_widgets.dart';
import 'package:akel_saleem/features/shared_features/support/view/widgets/info_text_card.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/color_manager.dart' hide ColorManager;
import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  static const String _desc =
      'تطبيق عقل سليم وجهتك الأولى للرعاية الصحية النفسية، تربطك بأفضل '
      'المتخصصين في مجال الصحة النفسية بطريقة سهلة وآمنة.';

  @override
  Widget build(BuildContext context) {
    return InfoPageScaffold(
      title: 'عن التطبيق',
      body: Column(
        children: [
          const SizedBox(height: 8),
          // TODO: غيّري المسار لمسار اللوجو عندك (مثلاً ImageAssets.logo)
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
            _desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              height: 1.7,

            ),
          ),
          const SizedBox(height: 16),
          const InfoTextCard(text: _desc),
          const SizedBox(height: 12),
          const InfoTextCard(text: _desc),
          const SizedBox(height: 12),
          const InfoTextCard(text: _desc),
          const SizedBox(height: 28),
          const SocialMediaSection(),
        ],
      ),
    );
  }
}
