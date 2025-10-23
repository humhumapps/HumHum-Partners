// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginationModel<T> _$PaginationModelFromJson<T>(
  Map json,
  T Function(Object? json) fromJsonT,
) =>
    PaginationModel<T>(
      json['CurrentPage'] as int,
      json['TotalCount'] as int,
      json['PageSize'] as int,
      data:
          (json['Data'] as List<dynamic>?)?.map(fromJsonT).toList() ?? const [],
    );

Map<String, dynamic> _$PaginationModelToJson<T>(
  PaginationModel<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'CurrentPage': instance.currentPage,
      'TotalCount': instance.totalCount,
      'PageSize': instance.pageSize,
      'Data': instance.data.map(toJsonT).toList(),
    };
