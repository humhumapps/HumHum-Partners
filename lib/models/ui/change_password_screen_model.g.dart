// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordScreenModel _$ChangePasswordScreenModelFromJson(Map json) =>
    ChangePasswordScreenModel(
      json['GoToMainScreen'] as bool,
      Employee.fromJson(Map<String, dynamic>.from(json['Employee'] as Map)),
    );

Map<String, dynamic> _$ChangePasswordScreenModelToJson(
        ChangePasswordScreenModel instance) =>
    <String, dynamic>{
      'GoToMainScreen': instance.goToMainScreen,
      'Employee': instance.employee.toJson(),
    };
