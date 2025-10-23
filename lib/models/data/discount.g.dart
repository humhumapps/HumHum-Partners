// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Discount _$DiscountFromJson(Map json) => Discount(
      $enumDecode(_$DiscountTypeEnumMap, json['DiscountType']),
      (json['Amount'] as num).toDouble(),
    );

Map<String, dynamic> _$DiscountToJson(Discount instance) => <String, dynamic>{
      'DiscountType': _$DiscountTypeEnumMap[instance.discountType]!,
      'Amount': instance.amount,
    };

const _$DiscountTypeEnumMap = {
  DiscountType.noDiscount: 0,
  DiscountType.value: 1,
  DiscountType.percentage: 2,
};
