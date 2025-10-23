// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_order_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeOrderDetails _$EmployeeOrderDetailsFromJson(Map json) =>
    EmployeeOrderDetails(
      id: json['Id'] as String,
      employeeId: json['EmployeeId'] as String?,
      captain: json['Captain'] == null
          ? null
          : UserDetails.fromJson(
              Map<String, dynamic>.from(json['Captain'] as Map)),
      serialNumber: json['SerialNumber'] as String,
      products: json['Products'] as String?,
      cart: (json['Cart'] as List<dynamic>?)
          ?.map(
              (e) => CartProduct.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      productsPrice: (json['ProductsPrice'] as num).toDouble(),
      pickUpLocation: DefinedLocation.fromJson(
          Map<String, dynamic>.from(json['PickUpLocation'] as Map)),
      captainLocation: const NullableLatLngConverter()
          .fromJson(json['CaptainLocation'] as List?),
      confirmationTime: json['ConfirmationTime'] == null
          ? null
          : DateTime.parse(json['ConfirmationTime'] as String),
      orderStatus: $enumDecode(_$OrderStatusEnumMap, json['OrderStatus']),
    );

Map<String, dynamic> _$EmployeeOrderDetailsToJson(
        EmployeeOrderDetails instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'EmployeeId': instance.employeeId,
      'Captain': instance.captain?.toJson(),
      'SerialNumber': instance.serialNumber,
      'Products': instance.products,
      'Cart': instance.cart?.map((e) => e.toJson()).toList(),
      'ProductsPrice': instance.productsPrice,
      'PickUpLocation': instance.pickUpLocation.toJson(),
      'CaptainLocation':
          const NullableLatLngConverter().toJson(instance.captainLocation),
      'ConfirmationTime': instance.confirmationTime?.toIso8601String(),
      'OrderStatus': _$OrderStatusEnumMap[instance.orderStatus]!,
    };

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
