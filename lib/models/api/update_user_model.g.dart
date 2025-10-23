// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateUserModel _$UpdateUserModelFromJson(Map json) => UpdateUserModel(
      name: json['Name'] as String? ?? "",
      mobileNumber: json['MobileNumber'] as String? ?? "",
      image: json['Image'] as String?,
    )..email = json['Email'] as String?;

Map<String, dynamic> _$UpdateUserModelToJson(UpdateUserModel instance) =>
    <String, dynamic>{
      'Name': instance.name,
      'Email': instance.email,
      'MobileNumber': instance.mobileNumber,
      'Image': instance.image,
    };
