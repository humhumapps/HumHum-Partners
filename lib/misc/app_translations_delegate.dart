import 'package:flutter/material.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/application.dart';
import 'package:humhum_partner/misc/const.dart';

class AppTranslationsDelegate extends LocalizationsDelegate<AppTr> {
  final Locale locale;

  const AppTranslationsDelegate(this.locale);

  @override
  bool isSupported(Locale locale) {
    return Application.supportedLanguagesCodes.contains(locale.languageCode);
  }

  @override
  Future<AppTr> load(Locale locale) async {
    return await AppTr.load(locale);
  }

  @override
  bool shouldReload(AppTranslationsDelegate old) {
    return old.locale.languageCode != Data.language;
  }
}
