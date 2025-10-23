// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse _$ApiResponseFromJson(Map json) => ApiResponse(
      error: json['Error'] as bool? ?? true,
      code: json['Code'] as int? ?? Codes.connectionFailed,
      messages: (json['Messages'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      data: (json['Data'] as Map?)?.map(
        (k, e) => MapEntry(k as String, e),
      ),
      arrayData: json['ArrayData'] as List<dynamic>?,
      values: (json['Values'] as Map?)?.map(
        (k, e) => MapEntry(k as String, e),
      ),
    );

Map<String, dynamic> _$ApiResponseToJson(ApiResponse instance) =>
    <String, dynamic>{
      'Error': instance.error,
      'Code': instance.code,
      'Messages': instance.messages,
      'Data': instance.data,
      'ArrayData': instance.arrayData,
      'Values': instance.values,
    };
