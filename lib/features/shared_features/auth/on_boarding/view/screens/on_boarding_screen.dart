import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/shared_features/auth/on_boarding/view/widgets/on_boarding_custom.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../utils/routes/app_routes.dart';
import '../../../../Chane_language/view/widgets/custom_translation_icon.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}
class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  final int pageCount = 3;
  void nextPage(int index) {
    if (index < pageCount - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }
  void _finishOnboarding() {
    TokenStorage.setOnboardingSeen();

    Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen);
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: CustomTranslationIcon(),),
      body: PageView(
        controller: controller,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          OnBoardingCustom(
            image: ImageAssets.onBoarding1,
            buttonText: context.tr("next"),
            title1: context.tr("onboarding_title_3"),
            title2:context.tr("onboarding_desc_3"),
            onTap: () => nextPage(0),
            showSkip: true,
          ),
          OnBoardingCustom(
            image: ImageAssets.onBoarding2,
            buttonText: context.tr("next"),
            title1: context.tr("onboarding_title_2"),
            title2:context.tr("onboarding_desc_2"),
            onTap: () => nextPage(1),
            showSkip: true,
          ),
          OnBoardingCustom(
            image: ImageAssets.onBoarding3,
            buttonText: context.tr("next"),
            title1: context.tr("onboarding_title_1"),
            title2:context.tr("onboarding_desc_1"),
            onTap: () =>nextPage(2),
          )
        ],
      ),
    );
  }
}

