import 'package:json_annotation/json_annotation.dart';

part 'login_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class LoginModel {
  String mobileNumber;

  String password;

  String token;

  int deviceType;

  String deviceId;

  LoginModel({
    required this.mobileNumber,
    required this.password,
    required this.token,
    required this.deviceType,
    required this.deviceId,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}
