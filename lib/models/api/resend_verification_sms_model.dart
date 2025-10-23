import 'package:json_annotation/json_annotation.dart';

part 'resend_verification_sms_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class ResendVerificationSmsModel {
  final String mobileNumber;

  final String deviceId;

  ResendVerificationSmsModel(this.mobileNumber, this.deviceId);

  factory ResendVerificationSmsModel.fromJson(Map<String, dynamic> json) =>
      _$ResendVerificationSmsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResendVerificationSmsModelToJson(this);
}
