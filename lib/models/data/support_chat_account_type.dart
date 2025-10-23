import 'package:json_annotation/json_annotation.dart';

enum SupportChatAccountType {
  @JsonValue(0)
  admin,

  @JsonValue(1)
  employee,

  @JsonValue(2)
  captain,

  @JsonValue(3)
  client,
}
