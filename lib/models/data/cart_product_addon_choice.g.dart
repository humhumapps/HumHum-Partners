// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product_addon_choice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartProductAddonChoice _$CartProductAddonChoiceFromJson(Map json) =>
    CartProductAddonChoice(
      json['Id'] as String,
      json['ArabicName'] as String,
      json['EnglishName'] as String,
      json['IsSelected'] as bool,
      json['IsPaid'] as bool,
      (json['Price'] as num).toDouble(),
    );

Map<String, dynamic> _$CartProductAddonChoiceToJson(
        CartProductAddonChoice instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ArabicName': instance.arabicName,
      'EnglishName': instance.englishName,
      'IsSelected': instance.isSelected,
      'IsPaid': instance.isPaid,
      'Price': instance.price,
    };
