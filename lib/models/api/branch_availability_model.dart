import 'package:json_annotation/json_annotation.dart';

part 'branch_availability_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class BranchAvailabilityModel {
  final String id;

  bool isAvailable;

  BranchAvailabilityModel(this.id, this.isAvailable);

  factory BranchAvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$BranchAvailabilityModelFromJson(json);

  Map<String, dynamic> toJson() => _$BranchAvailabilityModelToJson(this);
}
