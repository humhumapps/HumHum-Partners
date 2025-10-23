// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Employee _$EmployeeFromJson(Map json) => Employee(
      json['Id'] as String,
      json['Name'] as String,
      json['MobileNumber'] as String,
      json['Email'] as String,
      json['ProfilePhoto'] as String?,
      json['Uid'] as String,
      json['EnableNotifications'] as bool,
    );

Map<String, dynamic> _$EmployeeToJson(Employee instance) => <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'MobileNumber': instance.mobileNumber,
      'Email': instance.email,
      'ProfilePhoto': instance.profilePhoto,
      'Uid': instance.uid,
      'EnableNotifications': instance.enableNotifications,
    };
