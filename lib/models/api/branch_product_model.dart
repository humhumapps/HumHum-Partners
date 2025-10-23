import 'package:json_annotation/json_annotation.dart';

part 'branch_product_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class BranchProductModel {
  final String id;

  bool isAvailable;

  BranchProductModel(this.id, this.isAvailable);

  factory BranchProductModel.fromJson(Map<String, dynamic> json) =>
      _$BranchProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$BranchProductModelToJson(this);
}
