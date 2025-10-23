import 'dart:io';

import 'package:json_annotation/json_annotation.dart';

enum DeviceType {
@JsonValue(0)
android,

@JsonValue(1)
iOS,
}

DeviceType? getDeviceType() {
  DeviceType? deviceType;

  if (Platform.isAndroid) {
    deviceType = DeviceType.android;
  } else if (Platform.isIOS) {
    deviceType = DeviceType.iOS;
  }

  return deviceType;
}
