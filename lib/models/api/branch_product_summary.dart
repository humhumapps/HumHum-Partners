import 'package:humhum_partner/models/data/discount.dart';
import 'package:humhum_partner/models/data/product_addon.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_product_summary.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class BranchProductSummary {
  final String id;

  final String arabicName;

  final String englishName;

  final double price;

  final Discount? discount;

  final List<ProductAddon>? addons;

  final int position;

  bool isAvailable;

  BranchProductSummary(this.id, this.arabicName, this.englishName, this.price,
      this.discount, this.addons, this.position, this.isAvailable);

  factory BranchProductSummary.fromJson(Map<String, dynamic> json) =>
      _$BranchProductSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$BranchProductSummaryToJson(this);
}
