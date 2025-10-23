// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordModel _$ForgotPasswordModelFromJson(Map json) =>
    ForgotPasswordModel(
      mobileNumber: json['MobileNumber'] as String,
      deviceId: json['DeviceId'] as String,
    );

Map<String, dynamic> _$ForgotPasswordModelToJson(
        ForgotPasswordModel instance) =>
    <String, dynamic>{
      'MobileNumber': instance.mobileNumber,
      'DeviceId': instance.deviceId,
    };
