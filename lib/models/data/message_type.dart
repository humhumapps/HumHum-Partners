import 'package:json_annotation/json_annotation.dart';

enum MessageType {
  @JsonValue(0)
  text,

  @JsonValue(1)
  image,

  @JsonValue(2)
  location
}
