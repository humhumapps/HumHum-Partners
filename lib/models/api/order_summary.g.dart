// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderSummary _$OrderSummaryFromJson(Map json) => OrderSummary(
      id: json['Id'] as String,
      serialNumber: json['SerialNumber'] as String,
      productsPrice: (json['ProductsPrice'] as num).toDouble(),
      pickUpLocation: DefinedLocation.fromJson(
          Map<String, dynamic>.from(json['PickUpLocation'] as Map)),
      startTime:
          const DateTimeConverter().fromJson(json['StartTime'] as String),
      confirmationTime: _$JsonConverterFromJson<String, DateTime>(
          json['ConfirmationTime'], const DateTimeConverter().fromJson),
      acceptanceTime: _$JsonConverterFromJson<String, DateTime>(
          json['AcceptanceTime'], const DateTimeConverter().fromJson),
      dropOffTime: _$JsonConverterFromJson<String, DateTime>(
          json['DropOffTime'], const DateTimeConverter().fromJson),
      orderStatus: $enumDecode(_$OrderStatusEnumMap, json['OrderStatus']),
    );

Map<String, dynamic> _$OrderSummaryToJson(OrderSummary instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'SerialNumber': instance.serialNumber,
      'ProductsPrice': instance.productsPrice,
      'PickUpLocation': instance.pickUpLocation.toJson(),
      'StartTime': const DateTimeConverter().toJson(instance.startTime),
      'ConfirmationTime': _$JsonConverterToJson<String, DateTime>(
          instance.confirmationTime, const DateTimeConverter().toJson),
      'AcceptanceTime': _$JsonConverterToJson<String, DateTime>(
          instance.acceptanceTime, const DateTimeConverter().toJson),
      'DropOffTime': _$JsonConverterToJson<String, DateTime>(
          instance.dropOffTime, const DateTimeConverter().toJson),
      'OrderStatus': _$OrderStatusEnumMap[instance.orderStatus]!,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

const _$OrderStatusEnumMap = {
  OrderStatus.unConfirmed: 0,
  OrderStatus.confirmed: 1,
  OrderStatus.accepted: 2,
  OrderStatus.captainPickedUp: 3,
  OrderStatus.captainDroppedOff: 4,
  OrderStatus.canceledByClient: 5,
  OrderStatus.canceledByCaptain: 6,
  OrderStatus.noCaptainsFound: 7,
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
