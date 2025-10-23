// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordModel _$ChangePasswordModelFromJson(Map json) =>
    ChangePasswordModel(
      password: json['Password'] as String? ?? "",
      passwordConfirmation: json['PasswordConfirmation'] as String? ?? "",
    );

Map<String, dynamic> _$ChangePasswordModelToJson(
        ChangePasswordModel instance) =>
    <String, dynamic>{
      'Password': instance.password,
      'PasswordConfirmation': instance.passwordConfirmation,
    };
