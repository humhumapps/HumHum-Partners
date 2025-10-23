import 'package:json_annotation/json_annotation.dart';

enum ProductAddonType {
  @JsonValue(0)
  singleChoice,

  @JsonValue(1)
  singleMultipleChoice,

  @JsonValue(2)
  numeric,

  @JsonValue(3)
  multipleChoices,
}
