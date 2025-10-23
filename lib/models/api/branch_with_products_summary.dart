import 'package:humhum_partner/models/api/branch_products_summary.dart';
import 'package:humhum_partner/models/api/store_summary.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_with_products_summary.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class BranchWithProductsSummary {
  final String id;

  final String storeId;

  final StoreSummary? store;

  final String address;

  final List<BranchProductsSummary> products;

  BranchWithProductsSummary(
      this.id, this.storeId, this.store, this.address, this.products);

  factory BranchWithProductsSummary.fromJson(Map<String, dynamic> json) =>
      _$BranchWithProductsSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$BranchWithProductsSummaryToJson(this);
}
