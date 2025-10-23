// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreSummary _$StoreSummaryFromJson(Map json) => StoreSummary(
      json['Id'] as String,
      json['ArabicName'] as String,
      json['EnglishName'] as String,
      json['Image'] as String,
    );

Map<String, dynamic> _$StoreSummaryToJson(StoreSummary instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ArabicName': instance.arabicName,
      'EnglishName': instance.englishName,
      'Image': instance.image,
    };
