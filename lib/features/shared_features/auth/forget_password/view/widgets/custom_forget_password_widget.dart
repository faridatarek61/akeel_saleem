import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class CustomForgetPasswordWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final Widget widget;
  final Widget button;

  const CustomForgetPasswordWidget({
    super.key,
    required this.title,
    required this.subTitle,
    required this.widget,
    required this.button,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackGround(
      child: Column(
        children: [
          const SizedBox(height: 50),
          Image.asset(
            ImageAssets.logo,
            width: MediaQuery.widthOf(context) * 0.65,
          ),
          const SizedBox(height: 20),
          Text(title, style: AppTextStyles.font16W700black1A()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60),
            child: Text(subTitle, textAlign: TextAlign.center),
          ),
          const SizedBox(height: 30),
          widget,
          const SizedBox(height: 50),
          button,
        ],
      ),
    );
  }
}