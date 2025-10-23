import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/services/firebase_services.dart';
import 'package:humhum_partner/services/profile_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/splash_screen_state_store.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreen createState() => _SplashScreen();
}

class _SplashScreen extends State<SplashScreen>
    with RestorationMixin<SplashScreen> {
  late final ProfileApiService _profileApiService =
      GetIt.instance.get<ProfileApiService>();

  late final SessionService _sessionService =
      GetIt.instance.get<SessionService>();

  late final FirebaseServices _firebaseServices =
      GetIt.instance.get<FirebaseServices>();

  late Future<String?> _sessionToken;
  late Future<String?> _uid;

  final _store = SplashScreenStore(false);

  @override
  void initState() {
    super.initState();

    _sessionToken = _sessionService.getSessionToken();
    _uid = _sessionService.getUid();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
            statusBarColor: Theme.of(context).primaryColorDark,
            statusBarBrightness: Theme.of(context).brightness,
            statusBarIconBrightness: Brightness.light),
        child: SafeArea(
          child: FractionallySizedBox(
            heightFactor: 1.0,
            widthFactor: 1.0,
            child: Observer(
              builder: (context) => _store.didStop
                  ? const Center(
                      child: CircularProgressIndicator(
                        value: null,
                      ),
                    )
                  : Image.asset(
                      "images/splash_screen_background.gif",
                      fit: BoxFit.cover,
                      frameBuilder:
                          (context, widget, frame, wasSynchronouslyLoaded) {
                        if (frame != null && frame > 100) {
                          finishedAnimation();

                          return const SizedBox(height: 0);
                        }

                        return widget;
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Future finishedAnimation() async {
    if (SchedulerBinding.instance.schedulerPhase != SchedulerPhase.idle) {
      await SchedulerBinding.instance.endOfFrame;
    }

    _store.setDidStop(true);

    final bool? isUpToDate = await checkAppVersion();

    if (isUpToDate != true) {
      final forceUpdate = isUpToDate == false;
      final bool? updateResult = await handleOutdatedApp(forceUpdate);

      if (updateResult != true) {
        return;
      }
    }

    final String? sessionTokenValue = await _sessionToken;

    if (sessionTokenValue?.isNotEmpty != true) {
      Navigator.restorablePushNamed(context, Routes.loginScreen);

      return;
    }

    Data.sessionToken = sessionTokenValue!;

    Map<String, dynamic>? employeeJson = await tryGetEmployee(sessionTokenValue);

    if (employeeJson != null) {
      await _sessionService.setUser(jsonEncode(employeeJson));

      await _sessionService.setEnableNotifications(
          Employee.fromJson(employeeJson).enableNotifications);

      Navigator.restorablePushNamed(context, Routes.mainScreen,
          arguments: employeeJson);

      return;
    }

    final String? employeeJsonString = await _sessionService.getUser();

    if (employeeJsonString?.isNotEmpty != true) {
      Navigator.restorablePushNamed(context, Routes.loginScreen);

      return;
    }

    final Map<String, dynamic>? employeeMap = jsonDecode(employeeJsonString!);

    if (employeeMap == null) {
      Navigator.restorablePushNamed(context, Routes.loginScreen);

      return;
    }

    Navigator.restorablePushNamed(context, Routes.mainScreen,
        arguments: employeeMap);
  }

  Future<Map<String, dynamic>?> tryGetEmployee(String sessionToken) async {
    final String? uid = await _uid;

    if (uid == null) {
      return null;
    }

    final String? token = await _firebaseServices.getToken();

    final ApiResponse apiResponse =
        await _profileApiService.getEmployee(uid: uid, token: token);

    return apiResponse.data;
  }

  Future<bool?> checkAppVersion() async {
    if (Data.appSettings == null) {
      return true;
    }

    try {
      final packageInfo = await PackageInfo.fromPlatform();

      final int? settingsVersion;

      final DateTime? dateTime;

      if (Platform.isAndroid) {
        settingsVersion = Data.appSettings?.androidAppVersion;
        dateTime = Data.appSettings?.androidAppDate;
      } else if (Platform.isIOS) {
        settingsVersion = Data.appSettings?.iOSAppVersion;
        dateTime = Data.appSettings?.iOSAppDate;
      } else {
        settingsVersion = null;
        dateTime = null;
      }

      if (settingsVersion == null || settingsVersion == 0 || dateTime == null) {
        return true;
      }

      final int? appVersion = int.tryParse(packageInfo.buildNumber);

      if (appVersion == null) return true;

      final bool outdatedVersionCheck = appVersion < settingsVersion;

      final bool outdatedDateCheck = DateTime.now().toUtc().isAfter(dateTime);

      final bool? result;

      if (outdatedVersionCheck && outdatedDateCheck) {
        result = false;
      } else if (outdatedVersionCheck && !outdatedDateCheck) {
        result = null;
      } else {
        result = true;
      }

      return result;
    } catch (e) {
      debugPrint(e.toString());
    }

    return true;
  }

  Future<bool?> handleOutdatedApp(bool forceUpdate) async {
    final String message = Utils.isCurrentLanguage(Const.arabic, context)
        ? Data.appSettings!.outdatedAppArabicMessage
        : Data.appSettings!.outdatedAppEnglishMessage;

    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(AppTr.of(context).text("app_name")),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: Text(AppTr.of(context).text("update_now"),
                  style: const TextStyle(color: Colors.green)),
              onPressed: () async => openAppUpdateStore(),
            ),
            if (!forceUpdate)
              TextButton(
                child: Text(AppTr.of(context).text("update_later"),
                    style: const TextStyle(color: AppColors.accent)),
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
              )
          ],
          shape: const RoundedRectangleBorder(
            side: BorderSide(color: AppColors.accent),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        );
      },
    );
  }

  Future<void> openAppUpdateStore() async {
    if (Platform.isAndroid) {
      try {
        await launchUrl(Uri.parse("market://details?id=com.humhum.partner"));
      } catch (e) {
        debugPrint(e.toString());

        try {
          await launchUrl(
              Uri.parse(
                  "https://play.google.com/store/apps/details?id=com.humhum.partner"),
              mode: LaunchMode.externalApplication);
        } catch (e) {
          debugPrint(e.toString());
        }
      }

      return;
    }

    if (Platform.isIOS) {
      try {
        await launchUrl(Uri.parse(Data.appSettings!.iOSAppUrl!),
            mode: LaunchMode.externalApplication);
      } catch (e) {
        debugPrint(e.toString());
      }

      return;
    }
  }

  @override
  String? get restorationId => Routes.splashScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}
}
