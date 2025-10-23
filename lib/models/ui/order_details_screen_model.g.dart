// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderDetailsScreenModel _$OrderDetailsScreenModelFromJson(Map json) =>
    OrderDetailsScreenModel(
      OrderSummary.fromJson(Map<String, dynamic>.from(json['Order'] as Map)),
      Employee.fromJson(Map<String, dynamic>.from(json['Employee'] as Map)),
    );

Map<String, dynamic> _$OrderDetailsScreenModelToJson(
        OrderDetailsScreenModel instance) =>
    <String, dynamic>{
      'Order': instance.order.toJson(),
      'Employee': instance.employee.toJson(),
    };
