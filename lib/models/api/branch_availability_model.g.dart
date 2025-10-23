// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchAvailabilityModel _$BranchAvailabilityModelFromJson(Map json) =>
    BranchAvailabilityModel(
      json['Id'] as String,
      json['IsAvailable'] as bool,
    );

Map<String, dynamic> _$BranchAvailabilityModelToJson(
        BranchAvailabilityModel instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'IsAvailable': instance.isAvailable,
    };
