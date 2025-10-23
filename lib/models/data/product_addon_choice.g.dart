// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_addon_choice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductAddonChoice _$ProductAddonChoiceFromJson(Map json) => ProductAddonChoice(
      json['Id'] as String,
      json['ArabicName'] as String,
      json['EnglishName'] as String,
      json['IsPaid'] as bool,
      (json['Price'] as num).toDouble(),
      json['ActiveByDefault'] as bool,
    );

Map<String, dynamic> _$ProductAddonChoiceToJson(ProductAddonChoice instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ArabicName': instance.arabicName,
      'EnglishName': instance.englishName,
      'IsPaid': instance.isPaid,
      'Price': instance.price,
      'ActiveByDefault': instance.activeByDefault,
    };
