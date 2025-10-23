// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_mobile_number_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeMobileNumberModel _$ChangeMobileNumberModelFromJson(Map json) =>
    ChangeMobileNumberModel(
      mobileNumber: json['MobileNumber'] as String? ?? "",
    )..deviceId = json['DeviceId'] as String?;

Map<String, dynamic> _$ChangeMobileNumberModelToJson(
        ChangeMobileNumberModel instance) =>
    <String, dynamic>{
      'MobileNumber': instance.mobileNumber,
      'DeviceId': instance.deviceId,
    };
