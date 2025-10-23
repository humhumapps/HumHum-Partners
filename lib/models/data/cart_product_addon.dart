import 'package:humhum_partner/models/data/cart_product_addon_choice.dart';
import 'package:humhum_partner/models/data/product_addon_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cart_product_addon.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class CartProductAddon {
  final String id;

  final String arabicName;

  final String englishName;

  bool isSelected;

  final ProductAddonType addonType;

  final List<CartProductAddonChoice>? choices;

  final int? numericAddonMinimum;

  final int? numericAddonMaximum;

  final bool isPaid;

  final double price;

  int count;

  double totalAmount;

  CartProductAddon(
      this.id,
      this.arabicName,
      this.englishName,
      this.isSelected,
      this.addonType,
      this.choices,
      this.numericAddonMinimum,
      this.numericAddonMaximum,
      this.isPaid,
      this.price,
      this.count,
      this.totalAmount);

  factory CartProductAddon.fromJson(Map<String, dynamic> json) =>
      _$CartProductAddonFromJson(json);

  Map<String, dynamic> toJson() => _$CartProductAddonToJson(this);
}
