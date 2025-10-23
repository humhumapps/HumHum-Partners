import 'dart:ui';

import 'const.dart';

class Application {
  static final Application _application = Application._internal();

  factory Application() {
    return _application;
  }

  Application._internal();

  static const List<String> supportedLanguagesCodes = [
    Const.english,
    Const.arabic,
  ];

  Iterable<Locale> supportedLocales() => supportedLanguagesCodes.map<Locale>((language) => Locale(language));

  LocaleChangeCallback? onLocaleChanged;

  String? appLanguage;
}

Application application = Application();

typedef LocaleChangeCallback = void Function(Locale locale);
