import 'package:json_annotation/json_annotation.dart';

enum OrderStatus {
  @JsonValue(0)
  unConfirmed,

  @JsonValue(1)
  confirmed,

  @JsonValue(2)
  accepted,

  @JsonValue(3)
  captainPickedUp,

  @JsonValue(4)
  captainDroppedOff,

  @JsonValue(5)
  canceledByClient,

  @JsonValue(6)
  canceledByCaptain,

  @JsonValue(7)
  noCaptainsFound,
}
