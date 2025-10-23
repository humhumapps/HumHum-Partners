// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product_addon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartProductAddon _$CartProductAddonFromJson(Map json) => CartProductAddon(
      json['Id'] as String,
      json['ArabicName'] as String,
      json['EnglishName'] as String,
      json['IsSelected'] as bool,
      $enumDecode(_$ProductAddonTypeEnumMap, json['AddonType']),
      (json['Choices'] as List<dynamic>?)
          ?.map((e) => CartProductAddonChoice.fromJson(
              Map<String, dynamic>.from(e as Map)))
          .toList(),
      json['NumericAddonMinimum'] as int?,
      json['NumericAddonMaximum'] as int?,
      json['IsPaid'] as bool,
      (json['Price'] as num).toDouble(),
      json['Count'] as int,
      (json['TotalAmount'] as num).toDouble(),
    );

Map<String, dynamic> _$CartProductAddonToJson(CartProductAddon instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ArabicName': instance.arabicName,
      'EnglishName': instance.englishName,
      'IsSelected': instance.isSelected,
      'AddonType': _$ProductAddonTypeEnumMap[instance.addonType]!,
      'Choices': instance.choices?.map((e) => e.toJson()).toList(),
      'NumericAddonMinimum': instance.numericAddonMinimum,
      'NumericAddonMaximum': instance.numericAddonMaximum,
      'IsPaid': instance.isPaid,
      'Price': instance.price,
      'Count': instance.count,
      'TotalAmount': instance.totalAmount,
    };

const _$ProductAddonTypeEnumMap = {
  ProductAddonType.singleChoice: 0,
  ProductAddonType.singleMultipleChoice: 1,
  ProductAddonType.numeric: 2,
  ProductAddonType.multipleChoices: 3,
};
