// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_products_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchProductsModel _$BranchProductsModelFromJson(Map json) =>
    BranchProductsModel(
      json['Id'] as String,
      (json['Products'] as List<dynamic>)
          .map((e) =>
              BranchProductModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      json['IsAvailable'] as bool,
    );

Map<String, dynamic> _$BranchProductsModelToJson(
        BranchProductsModel instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Products': instance.products.map((e) => e.toJson()).toList(),
      'IsAvailable': instance.isAvailable,
    };
