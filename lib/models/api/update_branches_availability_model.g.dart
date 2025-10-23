// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_branches_availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateBranchesAvailabilityModel _$UpdateBranchesAvailabilityModelFromJson(
        Map json) =>
    UpdateBranchesAvailabilityModel(
      (json['Branches'] as List<dynamic>)
          .map((e) => BranchAvailabilityModel.fromJson(
              Map<String, dynamic>.from(e as Map)))
          .toList(),
    );

Map<String, dynamic> _$UpdateBranchesAvailabilityModelToJson(
        UpdateBranchesAvailabilityModel instance) =>
    <String, dynamic>{
      'Branches': instance.branches.map((e) => e.toJson()).toList(),
    };
