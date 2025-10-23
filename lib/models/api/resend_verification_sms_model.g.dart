// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resend_verification_sms_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResendVerificationSmsModel _$ResendVerificationSmsModelFromJson(Map json) =>
    ResendVerificationSmsModel(
      json['MobileNumber'] as String,
      json['DeviceId'] as String,
    );

Map<String, dynamic> _$ResendVerificationSmsModelToJson(
        ResendVerificationSmsModel instance) =>
    <String, dynamic>{
      'MobileNumber': instance.mobileNumber,
      'DeviceId': instance.deviceId,
    };
