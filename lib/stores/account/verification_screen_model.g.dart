// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verification_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerificationScreenModel _$VerificationScreenModelFromJson(Map json) =>
    VerificationScreenModel(
      apiAction: json['ApiAction'] as String,
      mobileNumber: json['MobileNumber'] as String,
      successMessage: json['SuccessMessage'] as String?,
      uid: json['Uid'] as String?,
    );

Map<String, dynamic> _$VerificationScreenModelToJson(
        VerificationScreenModel instance) =>
    <String, dynamic>{
      'ApiAction': instance.apiAction,
      'MobileNumber': instance.mobileNumber,
      'SuccessMessage': instance.successMessage,
      'Uid': instance.uid,
    };
