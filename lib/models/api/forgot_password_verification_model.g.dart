// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_verification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordVerificationModel _$ForgotPasswordVerificationModelFromJson(
        Map json) =>
    ForgotPasswordVerificationModel(
      mobileNumber: json['mobileNumber'] as String,
      verificationCode: json['verificationCode'] as String,
      token: json['token'] as String,
      deviceType: json['deviceType'] as int,
      deviceId: json['deviceId'] as String,
    );

Map<String, dynamic> _$ForgotPasswordVerificationModelToJson(
        ForgotPasswordVerificationModel instance) =>
    <String, dynamic>{
      'mobileNumber': instance.mobileNumber,
      'verificationCode': instance.verificationCode,
      'token': instance.token,
      'deviceType': instance.deviceType,
      'deviceId': instance.deviceId,
    };
