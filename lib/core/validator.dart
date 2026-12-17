import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class Validators {
  Validators._();

  static String? required(
    BuildContext context,
    String? value,
    String messageKey,
  ) {
    if (value == null || value.trim().isEmpty) {
      return context.tr(messageKey);
    }
    return null;
  }

  static String? password(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.tr("passwordRequired");
    }
    if (value.length < 6) {
      return context.tr("passwordMinLength");
    }
    return null;
  }

  static String? confirmPassword(
    BuildContext context,
    String? value,
    String originalPassword,
  ) {
    if (value == null || value.trim().isEmpty) {
      return context.tr("passwordRequired");
    }
    if (value != originalPassword) {
      return context.tr("passwordNotMatch");
    }
    return null;
  }

  static String? email(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.tr("emailRequired");
    }
    return null;
  }
}
