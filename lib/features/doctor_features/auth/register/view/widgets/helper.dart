

import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

TextStyle regBold(double size) =>
    AppTextStyles.font16W700black1A().copyWith(fontSize: size);

TextStyle regGrey(double size) => AppTextStyles.font16W500gray66(fontSize: size);

String? requiredField(String? v) =>
    (v == null || v.trim().isEmpty) ? 'fieldRequired'.tr() : null;

void showRegisterMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}