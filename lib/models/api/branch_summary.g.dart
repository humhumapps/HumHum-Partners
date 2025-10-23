// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchSummary _$BranchSummaryFromJson(Map json) => BranchSummary(
      json['Id'] as String,
      json['StoreId'] as String,
      json['EmployeeId'] as String,
      json['Address'] as String,
      json['IsAvailable'] as bool,
      StoreSummary.fromJson(Map<String, dynamic>.from(json['Store'] as Map)),
    );

Map<String, dynamic> _$BranchSummaryToJson(BranchSummary instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'StoreId': instance.storeId,
      'EmployeeId': instance.employeeId,
      'Address': instance.address,
      'IsAvailable': instance.isAvailable,
      'Store': instance.store.toJson(),
    };
