import 'package:akel_saleem/features/shared_features/Chane_language/controller/locale_controller.dart';
import 'package:akel_saleem/features/shared_features/Chane_language/view/widgets/custom_show_language_sheet.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class CustomTranslationIcon extends StatelessWidget {
  const CustomTranslationIcon({super.key});

  static const Color primaryColor = ColorManager.primary;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => showLanguageSheet(context),
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: ColorManager.binkF8,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: ColorManager.whiteFF.withValues(alpha: 0.3),
              width: 0.8,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                LocaleController.current(context).title,
                style: AppTextStyles.font16W700black1A(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(width: 5),
              Icon(Icons.language, size: 20, color: ColorManager.black1A),
            ],
          ),
        ),
      ),
    );
  }
}
