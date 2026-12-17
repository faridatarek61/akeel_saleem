import 'package:akel_saleem/features/shared_features/Chane_language/controller/locale_controller.dart';
import 'package:akel_saleem/features/shared_features/Chane_language/controller/reset_cubits_with_localization.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class LanguageOption extends StatelessWidget {
  const LanguageOption({
    super.key,
    required this.primaryColor,
    required this.parentContext,
    required this.sheetContext,
    required this.language,
  });

  final Color primaryColor;
  final BuildContext parentContext;
  final BuildContext sheetContext;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    final selected = LocaleController.isSelected(context, language);

    return InkWell(
      onTap: () async {
        await LocaleController.changeLanguage(parentContext, language);
       ResetCubitsWithLocalization.refreshData(parentContext);

      Navigator.pop(context);
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        decoration: BoxDecoration(
          color: selected
              ? primaryColor.withValues(alpha: 0.08)
              : ColorManager.whiteFF,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? primaryColor : ColorManager.grayB3,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? primaryColor : ColorManager.grayB3,
              size: 19,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                language.title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                  color: selected ? primaryColor : ColorManager.grayB3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
