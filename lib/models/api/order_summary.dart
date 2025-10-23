import 'package:humhum_partner/misc/date_time_formatter.dart';
import 'package:humhum_partner/misc/lat_lng_json_converter.dart';
import 'package:humhum_partner/models/api/defined_location.dart';
import 'package:humhum_partner/models/api/order_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_summary.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
@NullableLatLngConverter()
@DateTimeConverter()
class OrderSummary {
  final String id;

  final String serialNumber;

  final double productsPrice;

  final DefinedLocation pickUpLocation;

  final DateTime startTime;

  final DateTime? confirmationTime;

  final DateTime? acceptanceTime;

  final DateTime? dropOffTime;

  OrderStatus orderStatus;

  OrderSummary({
    required this.id,
    required this.serialNumber,
    required this.productsPrice,
    required this.pickUpLocation,
    required this.startTime,
    required this.confirmationTime,
    required this.acceptanceTime,
    required this.dropOffTime,
    required this.orderStatus,
  });

  factory OrderSummary.fromJson(Map<String, dynamic> json) => _$OrderSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$OrderSummaryToJson(this);

  @override
  bool operator ==(Object other) {
    if (other is OrderSummary) {
      return id == other.id;
    } else {
      return false;
    }
  }

  @override
  int get hashCode => id.hashCode;
}
