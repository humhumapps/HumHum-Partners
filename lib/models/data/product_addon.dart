import 'package:humhum_partner/models/data/product_addon_choice.dart';
import 'package:humhum_partner/models/data/product_addon_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_addon.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class ProductAddon {
  final String id;

  final String arabicName;

  final String englishName;

  final ProductAddonType addonType;

  final List<ProductAddonChoice>? choices;

  final int? numericAddonMinimum;

  final int? numericAddonMaximum;

  final bool isRequired;

  final bool isPaid;

  final double price;

  ProductAddon(
      this.id,
      this.arabicName,
      this.englishName,
      this.addonType,
      this.choices,
      this.numericAddonMinimum,
      this.numericAddonMaximum,
      this.isRequired,
      this.isPaid,
      this.price);

  factory ProductAddon.fromJson(Map<String, dynamic> json) =>
      _$ProductAddonFromJson(json);

  Map<String, dynamic> toJson() => _$ProductAddonToJson(this);
}
