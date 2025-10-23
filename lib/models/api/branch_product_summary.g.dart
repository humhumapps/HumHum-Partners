// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_product_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchProductSummary _$BranchProductSummaryFromJson(Map json) =>
    BranchProductSummary(
      json['Id'] as String,
      json['ArabicName'] as String,
      json['EnglishName'] as String,
      (json['Price'] as num).toDouble(),
      json['Discount'] == null
          ? null
          : Discount.fromJson(
              Map<String, dynamic>.from(json['Discount'] as Map)),
      (json['Addons'] as List<dynamic>?)
          ?.map(
              (e) => ProductAddon.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      json['Position'] as int,
      json['IsAvailable'] as bool,
    );

Map<String, dynamic> _$BranchProductSummaryToJson(
        BranchProductSummary instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ArabicName': instance.arabicName,
      'EnglishName': instance.englishName,
      'Price': instance.price,
      'Discount': instance.discount?.toJson(),
      'Addons': instance.addons?.map((e) => e.toJson()).toList(),
      'Position': instance.position,
      'IsAvailable': instance.isAvailable,
    };
