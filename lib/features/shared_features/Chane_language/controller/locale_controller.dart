import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


enum AppLanguage {
  arabic('ar'),
  english('en');

  const AppLanguage(this.code);

  final String code;
  String get title => this == AppLanguage.arabic ? 'arabic'.tr() : 'english'.tr();

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String code) {
    return values.firstWhere(
      (language) => language.code == code,
      orElse: () => LocaleController.defaultLanguage,
    );
  }
}


class LocaleController {
  LocaleController._();

  static const AppLanguage defaultLanguage = AppLanguage.arabic;

  static List<Locale> get supportedLocales =>
      AppLanguage.values.map((language) => language.locale).toList();

  static AppLanguage current(BuildContext context) =>
      AppLanguage.fromCode(context.locale.languageCode);

  static bool isSelected(BuildContext context, AppLanguage language) =>
      current(context) == language;

  static Future<void> changeLanguage(
      BuildContext context,
      AppLanguage language,
      ) async {
    if (isSelected(context, language)) {
      return;
    }

    await context.setLocale(language.locale);




  }
}