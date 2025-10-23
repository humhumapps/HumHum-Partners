import 'package:json_annotation/json_annotation.dart';

part 'change_mobile_number_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class ChangeMobileNumberModel {
  @JsonKey(ignore: true)
  String displayMobileNumber;

  String mobileNumber;

  String? deviceId;

  ChangeMobileNumberModel({
    this.displayMobileNumber = "",
    this.mobileNumber = "",
  });

  factory ChangeMobileNumberModel.fromJson(Map<String, dynamic> json) => _$ChangeMobileNumberModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeMobileNumberModelToJson(this);
}
