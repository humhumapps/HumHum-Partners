import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/app_translations_delegate.dart';
import 'package:humhum_partner/misc/application.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/screens/account/change_mobile_number_screen.dart';
import 'package:humhum_partner/screens/account/change_password_screen.dart';
import 'package:humhum_partner/screens/account/forgot_password_screen.dart';
import 'package:humhum_partner/screens/account/forgot_password_verification_screen.dart';
import 'package:humhum_partner/screens/account/login_screen.dart';
import 'package:humhum_partner/screens/account/sms_verification_screen.dart';
import 'package:humhum_partner/screens/general/display_image_screen.dart';
import 'package:humhum_partner/screens/general/pick_location_screen.dart';
import 'package:humhum_partner/screens/home/main_screen.dart';
import 'package:humhum_partner/screens/home/profile_screen.dart';
import 'package:humhum_partner/screens/home/settings_screen.dart';
import 'package:humhum_partner/screens/home/technical_support_screen.dart';
import 'package:humhum_partner/screens/orders/order_details_screen.dart';
import 'package:humhum_partner/screens/privacy_policy_screen.dart';
import 'package:humhum_partner/screens/splash_screen.dart';
import 'package:humhum_partner/screens/terms_and_conditions_screen.dart';
import 'package:humhum_partner/services/app_theme.dart';
import 'package:humhum_partner/services/general_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';

import 'screens/home/products_screen.dart';

class HumHumPartnerApp extends StatefulWidget {
  const HumHumPartnerApp({Key? key}) : super(key: key);

  @override
  _HumHumPartnerApp createState() => _HumHumPartnerApp();

  static void changeLanguage(BuildContext context, String languageCode) {
    bool isSupported =
        Application.supportedLanguagesCodes.contains(languageCode);

    if (!isSupported) {
      return;
    }

    final bool isCurrentTheSameLanguage =
        Utils.isCurrentLanguage(languageCode, context);

    if (isCurrentTheSameLanguage) {
      return;
    }

    _HumHumPartnerApp? appState =
        context.findAncestorStateOfType<_HumHumPartnerApp>();

    if (appState != null) {
      appState.changLanguage(languageCode);
    }
  }
}

class _HumHumPartnerApp extends State<HumHumPartnerApp>
    with AutomaticKeepAliveClientMixin<HumHumPartnerApp> {
  late final _appTheme = GetIt.instance.get<AppTheme>();
  late final _generalApiService = GetIt.instance.get<GeneralApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  late AppTranslationsDelegate _newLocaleDelegate;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _newLocaleDelegate = AppTranslationsDelegate(Locale(Data.language, ""));

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    return MaterialApp(
      restorationScopeId: "humhum_partner_app",
      onGenerateTitle: (context) => AppTr.of(context).text("app_name"),
      theme: _appTheme.getTheme(),
      color: AppColors.accent,
      initialRoute: Routes.splashScreen,
      onGenerateRoute: (RouteSettings settings) {
        final routes = <String, WidgetBuilder>{
          Routes.splashScreen: (context) => const SplashScreen(),
          Routes.loginScreen: (context) => const LoginScreen(),
          Routes.forgotPasswordScreen: (context) =>
              const ForgotPasswordScreen(),
          Routes.forgotPasswordVerificationScreen: (context) =>
              ForgotPasswordVerificationScreen(settings.arguments as String),
          Routes.changeMobileNumberScreen: (context) =>
              ChangeMobileNumberScreen(
                  Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.changePasswordScreen: (context) => ChangePasswordScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.smsVerificationScreen: (context) => SmsVerificationScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.termsAndConditionsScreen: (context) =>
              const TermsAndConditionsScreen(),
          Routes.privacyPolicyScreen: (context) => const PrivacyPolicyScreen(),
          Routes.mainScreen: (context) =>
              MainScreen(Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.productsScreen: (context) => ProductsScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.profileScreen: (context) => ProfileScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.technicalSupportScreen: (context) => TechnicalSupportScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.displayImageScreen: (context) => DisplayImageScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.pickLocationScreen: (context) => PickLocationScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.settingsScreen: (context) => SettingsScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
          Routes.orderDetailsScreen: (context) => OrderDetailsScreen(
              Map<String, dynamic>.from(settings.arguments as Map)),
        };

        WidgetBuilder builder = routes[settings.name]!;

        return MaterialPageRoute(
            builder: (context) => builder(context), settings: settings);
      },
      localizationsDelegates: [
        _newLocaleDelegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: application.supportedLocales(),
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        final String defaultLanguageCode = deviceLocale?.languageCode ?? "";

        bool isDefaultLanguageSupported = Application.supportedLanguagesCodes
            .any((language) => defaultLanguageCode.contains(language));

        Locale appLocale;

        if (application.appLanguage != null) {
          appLocale = Locale(application.appLanguage!, "");

          Data.language =
              appLocale.toLanguageTag().toLowerCase().contains(Const.arabic)
                  ? Const.arabic
                  : Const.english;
        } else if (isDefaultLanguageSupported) {
          appLocale = Locale(defaultLanguageCode, "");

          Data.language =
              appLocale.toLanguageTag().toLowerCase().contains(Const.arabic)
                  ? Const.arabic
                  : Const.english;
        } else {
          appLocale = Locale(Data.language, "");
        }

        //_newLocaleDelegate.load(appLocale);

        _generalApiService.getAppSettings().then((appSettings) {
          if (appSettings != null) {
            Data.appSettings = appSettings;
          }
        });

        return appLocale;
      },
      locale: _newLocaleDelegate.locale,
      debugShowCheckedModeBanner: false,
    );
  }

  Future<void> changLanguage(String languageCode) async {
    _sessionService.setAppLanguage(languageCode);

    setState(() {
      Data.language = application.appLanguage = languageCode;

      if (languageCode == Const.english) {
        Data.fontFamily = Fonts.poppins;
      } else {
        Data.fontFamily = Fonts.balooBhaijaan2;
      }
    });
  }

  @override
  bool get wantKeepAlive => true;
}
