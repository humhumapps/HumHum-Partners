// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerificationModel _$VerificationModelFromJson(Map json) => VerificationModel(
      mobileNumber: json['MobileNumber'] as String,
      verificationCode: json['VerificationCode'] as String,
      token: json['Token'] as String,
      deviceType: json['DeviceType'] as int,
      deviceId: json['DeviceId'] as String,
    );

Map<String, dynamic> _$VerificationModelToJson(VerificationModel instance) =>
    <String, dynamic>{
      'MobileNumber': instance.mobileNumber,
      'VerificationCode': instance.verificationCode,
      'Token': instance.token,
      'DeviceType': instance.deviceType,
      'DeviceId': instance.deviceId,
    };
