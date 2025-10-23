import 'package:json_annotation/json_annotation.dart';

part 'forgot_password_verification_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.none, checked: false, explicitToJson: true, anyMap: true)
class ForgotPasswordVerificationModel {
  String mobileNumber;

  String verificationCode;

  String token;

  int deviceType;

  String deviceId;

  ForgotPasswordVerificationModel({
    required this.mobileNumber,
    required this.verificationCode,
    required this.token,
    required this.deviceType,
    required this.deviceId,
  });

  factory ForgotPasswordVerificationModel.fromJson(Map<String, dynamic> json) => _$ForgotPasswordVerificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordVerificationModelToJson(this);
}
