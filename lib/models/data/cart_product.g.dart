// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartProduct _$CartProductFromJson(Map json) => CartProduct(
      json['Id'] as String,
      json['ProductId'] as String,
      json['ArabicName'] as String,
      json['EnglishName'] as String,
      json['ArabicDescription'] as String?,
      json['EnglishDescription'] as String?,
      (json['Price'] as num).toDouble(),
      json['Discount'] == null
          ? null
          : Discount.fromJson(
              Map<String, dynamic>.from(json['Discount'] as Map)),
      (json['Addons'] as List<dynamic>?)
          ?.map((e) =>
              CartProductAddon.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      json['Image'] as String,
      (json['ItemTotalPrice'] as num).toDouble(),
      json['Count'] as int,
      (json['TotalPrice'] as num).toDouble(),
      (json['TotalDiscount'] as num).toDouble(),
      (json['NetAmount'] as num).toDouble(),
    )..note = json['Note'] as String?;

Map<String, dynamic> _$CartProductToJson(CartProduct instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ProductId': instance.productId,
      'ArabicName': instance.arabicName,
      'EnglishName': instance.englishName,
      'ArabicDescription': instance.arabicDescription,
      'EnglishDescription': instance.englishDescription,
      'Price': instance.price,
      'Discount': instance.discount?.toJson(),
      'Addons': instance.addons?.map((e) => e.toJson()).toList(),
      'Image': instance.image,
      'ItemTotalPrice': instance.itemTotalPrice,
      'Count': instance.count,
      'TotalPrice': instance.totalPrice,
      'TotalDiscount': instance.totalDiscount,
      'NetAmount': instance.netAmount,
      'Note': instance.note,
    };
