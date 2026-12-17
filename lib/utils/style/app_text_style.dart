



import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/cupertino.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String _fontFamily = 'Ping AR + LT';

  static TextStyle font16W500gray66({
    Color? color,
    double? fontSize,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      color: color ?? ColorManager.gray66,
      fontSize: fontSize ?? 16,
      fontWeight: fontWeight,
    );
  }
  static TextStyle font14W500WhiteFF({
    Color? color,
    double? fontSize,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      color: color ?? ColorManager.whiteFF,
      fontSize: fontSize ?? 14,
      fontWeight: fontWeight,
    );
  }
  static TextStyle font16W700black1A({
    Color? color,
    double? fontSize,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      color: color ?? ColorManager.black1A,
      fontSize: fontSize ?? 16,
      fontWeight: fontWeight,
    );
  }
  static TextStyle font14W800whiteFF({
    Color? color,
    double? fontSize,
    FontWeight fontWeight = FontWeight.w800,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      color: color ?? ColorManager.whiteFF,
      fontSize: fontSize ?? 12,
      fontWeight: fontWeight,
    );
  }
}

