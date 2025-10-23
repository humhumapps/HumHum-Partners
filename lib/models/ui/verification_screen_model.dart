import 'package:json_annotation/json_annotation.dart';

part 'verification_screen_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class VerificationScreenModel {
  final String apiAction;

  final String mobileNumber;

  final String? successMessage;

  final String? uid;

  VerificationScreenModel({
    required this.apiAction,
    required this.mobileNumber,
    this.successMessage,
    this.uid,
  });

  factory VerificationScreenModel.fromJson(Map<String, dynamic> json) => _$VerificationScreenModelFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationScreenModelToJson(this);
}
