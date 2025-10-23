// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginModel _$LoginModelFromJson(Map json) => LoginModel(
      mobileNumber: json['MobileNumber'] as String,
      password: json['Password'] as String,
      token: json['Token'] as String,
      deviceType: json['DeviceType'] as int,
      deviceId: json['DeviceId'] as String,
    );

Map<String, dynamic> _$LoginModelToJson(LoginModel instance) =>
    <String, dynamic>{
      'MobileNumber': instance.mobileNumber,
      'Password': instance.password,
      'Token': instance.token,
      'DeviceType': instance.deviceType,
      'DeviceId': instance.deviceId,
    };
