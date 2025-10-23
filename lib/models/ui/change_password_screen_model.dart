import 'package:humhum_partner/models/data/employee.dart';
import 'package:json_annotation/json_annotation.dart';

part 'change_password_screen_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class ChangePasswordScreenModel {
  final bool goToMainScreen;

  final Employee employee;

  ChangePasswordScreenModel(this.goToMainScreen, this.employee);

  factory ChangePasswordScreenModel.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordScreenModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordScreenModelToJson(this);
}
