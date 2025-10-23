import 'dart:io';

import 'package:device_info/device_info.dart';
import 'package:flutter/foundation.dart';
import 'package:humhum_partner/misc/const.dart';

class SessionService {
  static const String _enableNotificationsKey = "enable_notifications";
  static const String _languageKey = "language";
  static const String _sessionTokenKey = "session_token";
  static const String _isFirstLaunchKey = "is_first_launch";
  static const String _userKey = "user";
  static const String _uidKey = "uid";

  Future<String?> getAppLanguage() async {
    try {
      final appLanguage = await Const.appMethodChannel
          .invokeMethod("get_settings_value", _languageKey) as String?;

      return appLanguage;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> setAppLanguage(String appLanguage) async {
    try {
      await Const.appMethodChannel.invokeMethod(
        "set_settings_value",
        {
          "key": _languageKey,
          "value": appLanguage,
        },
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<String?> getSessionToken() async {
    try {
      final sessionToken = await Const.appMethodChannel
          .invokeMethod("get_settings_value", _sessionTokenKey) as String?;

      return sessionToken;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> setSessionToken(String? sessionToken) async {
    try {
      await Const.appMethodChannel.invokeMethod(
        "set_settings_value",
        {
          "key": _sessionTokenKey,
          "value": sessionToken,
        },
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<bool?> getEnableNotifications() async {
    try {
      final enableNotification = await Const.appMethodChannel
          .invokeMethod("get_settings_value", _enableNotificationsKey) as bool?;

      return enableNotification;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> setEnableNotifications(bool enableNotifications) async {
    try {
      await Const.appMethodChannel.invokeMethod(
        "set_settings_value",
        {
          "key": _enableNotificationsKey,
          "value": enableNotifications,
        },
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<String> getDeviceId() async {
    try {
      final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

      if (Platform.isAndroid) {
        return (await deviceInfoPlugin.androidInfo).androidId;
      } else if (Platform.isIOS) {
        return (await deviceInfoPlugin.iosInfo).identifierForVendor;
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    return "";
  }

  Future<String?> getUser() async {
    try {
      final user = await Const.appMethodChannel
          .invokeMethod("get_settings_value", _userKey) as String?;

      return user;
    } catch (e) {
      debugPrint(e.toString());
    }

    return null;
  }

  Future<void> setUser(String user) async {
    try {
      await Const.appMethodChannel.invokeMethod(
        "set_settings_value",
        {
          "key": _userKey,
          "value": user,
        },
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<String?> getUid() async {
    try {
      final user = await Const.appMethodChannel
          .invokeMethod("get_settings_value", _uidKey) as String?;

      return user;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> setUid(String user) async {
    try {
      await Const.appMethodChannel.invokeMethod(
        "set_settings_value",
        {
          "key": _uidKey,
          "value": user,
        },
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> signOut() async {
    Data.sessionToken = "";

    await setSessionToken("");

    await setUser("");

    await setUid("");
  }
}
