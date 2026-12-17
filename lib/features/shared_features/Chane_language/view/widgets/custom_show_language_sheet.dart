import 'package:akel_saleem/features/shared_features/Chane_language/controller/locale_controller.dart';
import 'package:akel_saleem/features/shared_features/Chane_language/view/widgets/language_option.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


void showLanguageSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: ColorManager.linear2,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (sheetContext) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
        child: Column(

          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Image.asset(ImageAssets.translate,width: 70,height: 70),
            const SizedBox(height: 10),

            Text(
                'changeLanguage'.tr(),


                style: AppTextStyles.font16W700black1A(
                    fontWeight: FontWeight.w600,
                    fontSize: 20
                )
            ),

            const SizedBox(height: 25),

            for (final language in AppLanguage.values) ...[
              LanguageOption(
                primaryColor: ColorManager.primary,
                parentContext: context,
                sheetContext: sheetContext,
                language: language,
              ),
              if (language != AppLanguage.values.last)
                const SizedBox(height: 20),
            ],
          ],
        ),
      );
    },
  );
}
