// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_products_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchProductsSummary _$BranchProductsSummaryFromJson(Map json) =>
    BranchProductsSummary(
      json['Id'] as String,
      json['CategoryArabicName'] as String,
      json['CategoryEnglishName'] as String,
      json['Position'] as int,
      (json['Products'] as List<dynamic>)
          .map((e) => BranchProductSummary.fromJson(
              Map<String, dynamic>.from(e as Map)))
          .toList(),
      json['IsAvailable'] as bool,
    );

Map<String, dynamic> _$BranchProductsSummaryToJson(
        BranchProductsSummary instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'CategoryArabicName': instance.categoryArabicName,
      'CategoryEnglishName': instance.categoryEnglishName,
      'Position': instance.position,
      'Products': instance.products.map((e) => e.toJson()).toList(),
      'IsAvailable': instance.isAvailable,
    };
