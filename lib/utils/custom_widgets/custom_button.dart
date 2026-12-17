import 'dart:ui';

import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

import '../style/app_text_style.dart' show AppTextStyles;


class CustomButton extends StatelessWidget {
  final String? text;
  final Widget? child;
  final void Function()? onPressed;
  final double width;
  final double height;
  final Color? color;
  final Color? fontColor;
  final double fontSize;
  final double? radius;

  const CustomButton({
    super.key,
    this.text,
    this.child,
    required this.onPressed,
    this.color,
    this.width = 335,
    this.height = 50,
    this.fontSize = 18,
    this.fontColor,
    this.radius,
  }) : assert(text != null || child != null, 'Either text or child must be provided');

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(

      style: ElevatedButton.styleFrom(
        minimumSize: Size(width, height),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius ?? 100),
        ),
        disabledBackgroundColor: color ?? ColorManager.grayB3,
        backgroundColor: color ?? ColorManager.primary,
      ),
      onPressed: onPressed,

      child:
      child ??
          Text(
            text!,
            style: AppTextStyles.font14W800whiteFF(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: fontColor,
            ),
          ),
    );
  }
}