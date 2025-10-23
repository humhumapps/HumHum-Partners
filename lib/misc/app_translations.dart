import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class AppTr {
  Locale locale;
  static Map<String, dynamic>? _localisedValues;

  AppTr(this.locale) {
    _localisedValues = null;
  }

  static AppTr of(BuildContext context) {
    return Localizations.of<AppTr>(context, AppTr)!;
  }

  static Future<AppTr> load(Locale locale) async {
    final appTranslations = AppTr(locale);

    final String jsonContent = await rootBundle.loadString("locales/${locale.languageCode}.json");

    debugPrint("locales/${locale.languageCode}.json");

    _localisedValues = json.decode(jsonContent);

    return appTranslations;
  }

  get currentLanguage => locale.languageCode;

  String text(String key) {
    if (_localisedValues == null) {
      return "";
    }

    return _localisedValues?[key] ?? "";
  }
}
