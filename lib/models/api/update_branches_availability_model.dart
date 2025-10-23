import 'package:humhum_partner/models/api/branch_availability_model.dart';

import 'package:json_annotation/json_annotation.dart';

part 'update_branches_availability_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class UpdateBranchesAvailabilityModel {
  final List<BranchAvailabilityModel> branches;

  UpdateBranchesAvailabilityModel(this.branches);

  factory UpdateBranchesAvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateBranchesAvailabilityModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateBranchesAvailabilityModelToJson(this);
}
