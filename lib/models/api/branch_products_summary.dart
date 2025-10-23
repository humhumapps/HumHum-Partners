import 'package:humhum_partner/models/api/branch_product_summary.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_products_summary.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class BranchProductsSummary {
  final String id;

  final String categoryArabicName;

  final String categoryEnglishName;

  final int position;

  final List<BranchProductSummary> products;

  bool isAvailable;

  BranchProductsSummary(this.id, this.categoryArabicName,
      this.categoryEnglishName, this.position, this.products, this.isAvailable);

  factory BranchProductsSummary.fromJson(Map<String, dynamic> json) =>
      _$BranchProductsSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$BranchProductsSummaryToJson(this);
}
