import 'package:json_annotation/json_annotation.dart';

part 'product_addon_choice.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class ProductAddonChoice {
  final String id;

  final String arabicName;

  final String englishName;

  final bool isPaid;

  final double price;

  final bool activeByDefault;

  ProductAddonChoice(this.id, this.arabicName, this.englishName, this.isPaid,
      this.price, this.activeByDefault);

  factory ProductAddonChoice.fromJson(Map<String, dynamic> json) =>
      _$ProductAddonChoiceFromJson(json);

  Map<String, dynamic> toJson() => _$ProductAddonChoiceToJson(this);
}
