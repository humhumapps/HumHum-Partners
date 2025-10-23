import 'package:humhum_partner/models/api/store_summary.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_summary.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class BranchSummary {
  final String id;

  final String storeId;

  final String employeeId;

  final String address;

  final bool isAvailable;

  final StoreSummary store;

  BranchSummary(this.id, this.storeId, this.employeeId, this.address,
      this.isAvailable, this.store);

  factory BranchSummary.fromJson(Map<String, dynamic> json) =>
      _$BranchSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$BranchSummaryToJson(this);
}
