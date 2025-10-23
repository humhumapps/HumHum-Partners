import 'package:humhum_partner/models/data/cart_product_addon.dart';
import 'package:humhum_partner/models/data/discount.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cart_product.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class CartProduct {
  final String id;

  final String productId;

  final String arabicName;

  final String englishName;

  final String? arabicDescription;

  final String? englishDescription;

  final double price;

  final Discount? discount;

  final List<CartProductAddon>? addons;

  final String image;

  double itemTotalPrice;

  int count;

  double totalPrice;

  double totalDiscount;

  double netAmount;

  String? note;

  CartProduct(
      this.id,
      this.productId,
      this.arabicName,
      this.englishName,
      this.arabicDescription,
      this.englishDescription,
      this.price,
      this.discount,
      this.addons,
      this.image,
      this.itemTotalPrice,
      this.count,
      this.totalPrice,
      this.totalDiscount,
      this.netAmount);

  factory CartProduct.fromJson(Map<String, dynamic> json) =>
      _$CartProductFromJson(json);

  Map<String, dynamic> toJson() => _$CartProductToJson(this);
}
