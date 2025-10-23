import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_partner/misc/lat_lng_json_converter.dart';
import 'package:humhum_partner/models/api/defined_location.dart';
import 'package:humhum_partner/models/api/order_status.dart';
import 'package:humhum_partner/models/api/user_details.dart';
import 'package:humhum_partner/models/data/cart_product.dart';
import 'package:json_annotation/json_annotation.dart';

part 'employee_order_details.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
@NullableLatLngConverter()
class EmployeeOrderDetails {
  final String id;

  final String? employeeId;

  final UserDetails? captain;

  final String serialNumber;

  final String? products;

  final List<CartProduct>? cart;

  final double productsPrice;

  final DefinedLocation pickUpLocation;

  final LatLng? captainLocation;

  final DateTime? confirmationTime;

  final OrderStatus orderStatus;

  EmployeeOrderDetails({
    required this.id,
    required this.employeeId,
    required this.captain,
    required this.serialNumber,
    required this.products,
    required this.cart,
    required this.productsPrice,
    required this.pickUpLocation,
    required this.captainLocation,
    required this.confirmationTime,
    required this.orderStatus,
  });

  factory EmployeeOrderDetails.fromJson(Map<String, dynamic> json) =>
      _$EmployeeOrderDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeOrderDetailsToJson(this);
}
