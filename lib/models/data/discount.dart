import 'package:json_annotation/json_annotation.dart';

part 'discount.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class Discount {
  final DiscountType discountType;

  final double amount;

  Discount(this.discountType, this.amount);

  factory Discount.fromJson(Map<String, dynamic> json) =>
      _$DiscountFromJson(json);

  Map<String, dynamic> toJson() => _$DiscountToJson(this);
}

enum DiscountType {
  @JsonValue(0)
  noDiscount,

  @JsonValue(1)
  value,

  @JsonValue(2)
  percentage,
}
