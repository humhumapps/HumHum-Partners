import 'package:humhum_partner/models/api/branch_product_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'branch_products_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class BranchProductsModel {
  final String id;

  final List<BranchProductModel> products;

  bool isAvailable;

  BranchProductsModel(this.id, this.products, this.isAvailable);

  factory BranchProductsModel.fromJson(Map<String, dynamic> json) =>
      _$BranchProductsModelFromJson(json);

  Map<String, dynamic> toJson() => _$BranchProductsModelToJson(this);
}
