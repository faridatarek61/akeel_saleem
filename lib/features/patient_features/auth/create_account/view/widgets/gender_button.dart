import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class GenderButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const GenderButton({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? ColorManager.primary : ColorManager.whiteFF,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: ColorManager.primary),
          ),
          child: Text(
            text,
            style: AppTextStyles.font16W700black1A().copyWith(
              color: isSelected ? ColorManager.whiteFF : ColorManager.primary,
            ),
          ),
        ),
      ),
    );
  }
}
