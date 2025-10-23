import 'package:json_annotation/json_annotation.dart';

part 'employee.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class Employee {
  String id;

  String name;

  String mobileNumber;

  String email;

  String? profilePhoto;

  String uid;

  bool enableNotifications;

  Employee(this.id, this.name, this.mobileNumber, this.email, this.profilePhoto,
      this.uid, this.enableNotifications);

  factory Employee.fromJson(Map<String, dynamic> json) =>
      _$EmployeeFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeToJson(this);
}
