// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_with_products_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchWithProductsSummary _$BranchWithProductsSummaryFromJson(Map json) =>
    BranchWithProductsSummary(
      json['Id'] as String,
      json['StoreId'] as String,
      json['Store'] == null
          ? null
          : StoreSummary.fromJson(
              Map<String, dynamic>.from(json['Store'] as Map)),
      json['Address'] as String,
      (json['Products'] as List<dynamic>)
          .map((e) => BranchProductsSummary.fromJson(
              Map<String, dynamic>.from(e as Map)))
          .toList(),
    );

Map<String, dynamic> _$BranchWithProductsSummaryToJson(
        BranchWithProductsSummary instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'StoreId': instance.storeId,
      'Store': instance.store?.toJson(),
      'Address': instance.address,
      'Products': instance.products.map((e) => e.toJson()).toList(),
    };
