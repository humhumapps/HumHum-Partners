import 'package:humhum_partner/models/api/order_summary.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_details_screen_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class OrderDetailsScreenModel {
  final OrderSummary order;

  final Employee employee;

  OrderDetailsScreenModel(this.order, this.employee);

  factory OrderDetailsScreenModel.fromJson(Map<String, dynamic> json) => _$OrderDetailsScreenModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsScreenModelToJson(this);
}
