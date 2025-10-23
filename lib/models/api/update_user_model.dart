import 'package:json_annotation/json_annotation.dart';

part 'update_user_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class UpdateUserModel {
  String name;

  String? email;

  @JsonKey(ignore: true)
  String displayMobileNumber;

  String mobileNumber;

  String? image;

  UpdateUserModel({
    this.name = "",
    this.displayMobileNumber = "",
    this.mobileNumber = "",
    this.image,
  });

  factory UpdateUserModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateUserModelToJson(this);
}
