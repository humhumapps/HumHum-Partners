// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSettings _$AppSettingsFromJson(Map json) => AppSettings(
      json['AndroidAppVersion'] as int,
      _$JsonConverterFromJson<String, DateTime>(
          json['AndroidAppDate'], const DateTimeConverter().fromJson),
      json['iOSAppVersion'] as int,
      _$JsonConverterFromJson<String, DateTime>(
          json['iOSAppDate'], const DateTimeConverter().fromJson),
      json['ArabicTermsAndConditions'] as String,
      json['ArabicPrivacyPolicy'] as String,
      json['EnglishTermsAndConditions'] as String,
      json['EnglishPrivacyPolicy'] as String,
      json['OutdatedAppArabicMessage'] as String,
      json['OutdatedAppEnglishMessage'] as String,
      json['IOSAppUrl'] as String?,
      json['SmsVerificationResendTime'] as int,
    );

Map<String, dynamic> _$AppSettingsToJson(AppSettings instance) =>
    <String, dynamic>{
      'AndroidAppVersion': instance.androidAppVersion,
      'AndroidAppDate': _$JsonConverterToJson<String, DateTime>(
          instance.androidAppDate, const DateTimeConverter().toJson),
      'iOSAppVersion': instance.iOSAppVersion,
      'iOSAppDate': _$JsonConverterToJson<String, DateTime>(
          instance.iOSAppDate, const DateTimeConverter().toJson),
      'ArabicTermsAndConditions': instance.arabicTermsAndConditions,
      'ArabicPrivacyPolicy': instance.arabicPrivacyPolicy,
      'EnglishTermsAndConditions': instance.englishTermsAndConditions,
      'EnglishPrivacyPolicy': instance.englishPrivacyPolicy,
      'OutdatedAppArabicMessage': instance.outdatedAppArabicMessage,
      'OutdatedAppEnglishMessage': instance.outdatedAppEnglishMessage,
      'IOSAppUrl': instance.iOSAppUrl,
      'SmsVerificationResendTime': instance.smsVerificationResendTime,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
