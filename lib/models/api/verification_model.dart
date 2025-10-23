import 'package:json_annotation/json_annotation.dart';

part 'verification_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class VerificationModel {
  String mobileNumber;

  String verificationCode;

  String token;

  int deviceType;

  String deviceId;

  VerificationModel({
    required this.mobileNumber,
    required this.verificationCode,
    required this.token,
    required this.deviceType,
    required this.deviceId,
  });

  factory VerificationModel.fromJson(Map<String, dynamic> json) => _$VerificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationModelToJson(this);
}
