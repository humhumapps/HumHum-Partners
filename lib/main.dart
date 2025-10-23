import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/app.dart';
import 'package:humhum_partner/misc/application.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/services/account_api_service.dart';
import 'package:humhum_partner/services/api_service.dart';
import 'package:humhum_partner/services/app_theme.dart';
import 'package:humhum_partner/services/firebase_services.dart';
import 'package:humhum_partner/services/general_api_service.dart';
import 'package:humhum_partner/services/location_service.dart';
import 'package:humhum_partner/services/orders_api_service.dart';
import 'package:humhum_partner/services/profile_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/services/stores_api_service.dart';
import 'package:humhum_partner/services/technical_support_api_service.dart';

Future<void> main() async {
  HttpOverrides.global = MyHttpOverrides();

  WidgetsFlutterBinding.ensureInitialized();

  setUpServices();

  await GetIt.instance.get<FirebaseServices>().initialize();

  application.appLanguage = await GetIt.instance.get<SessionService>().getAppLanguage();

  if (application.appLanguage == Const.english) {
    Data.fontFamily = Fonts.poppins;
  } else {
    Data.fontFamily = Fonts.balooBhaijaan2;
  }

  Data.sessionToken = await GetIt.instance.get<SessionService>().getSessionToken() ?? "";

  runApp(const HumHumPartnerApp());
}

void setUpServices() {
  GetIt.instance.registerLazySingleton<AccountApiService>(() => AccountApiService());
  GetIt.instance.registerLazySingleton<ApiService>(() => ApiService());
  GetIt.instance.registerLazySingleton<AppTheme>(() => AppTheme());
  GetIt.instance.registerLazySingleton<FirebaseServices>(() => FirebaseServices());
  GetIt.instance.registerLazySingleton<GeneralApiService>(() => GeneralApiService());
  GetIt.instance.registerLazySingleton<LocationService>(() => LocationService());
  GetIt.instance.registerLazySingleton<OrdersApiService>(() => OrdersApiService());
  GetIt.instance.registerLazySingleton<ProfileApiService>(() => ProfileApiService());
  GetIt.instance.registerLazySingleton<SessionService>(() => SessionService());
  GetIt.instance.registerLazySingleton<StoresApiService>(() => StoresApiService());
  GetIt.instance.registerLazySingleton<TechnicalSupportApiService>(() => TechnicalSupportApiService());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}
