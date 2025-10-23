// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_addon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductAddon _$ProductAddonFromJson(Map json) => ProductAddon(
      json['Id'] as String,
      json['ArabicName'] as String,
      json['EnglishName'] as String,
      $enumDecode(_$ProductAddonTypeEnumMap, json['AddonType']),
      (json['Choices'] as List<dynamic>?)
          ?.map((e) =>
              ProductAddonChoice.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      json['NumericAddonMinimum'] as int?,
      json['NumericAddonMaximum'] as int?,
      json['IsRequired'] as bool,
      json['IsPaid'] as bool,
      (json['Price'] as num).toDouble(),
    );

Map<String, dynamic> _$ProductAddonToJson(ProductAddon instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ArabicName': instance.arabicName,
      'EnglishName': instance.englishName,
      'AddonType': _$ProductAddonTypeEnumMap[instance.addonType]!,
      'Choices': instance.choices?.map((e) => e.toJson()).toList(),
      'NumericAddonMinimum': instance.numericAddonMinimum,
      'NumericAddonMaximum': instance.numericAddonMaximum,
      'IsRequired': instance.isRequired,
      'IsPaid': instance.isPaid,
      'Price': instance.price,
    };

const _$ProductAddonTypeEnumMap = {
  ProductAddonType.singleChoice: 0,
  ProductAddonType.singleMultipleChoice: 1,
  ProductAddonType.numeric: 2,
  ProductAddonType.multipleChoices: 3,
};
