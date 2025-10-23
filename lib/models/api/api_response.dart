import 'package:humhum_partner/misc/const.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class ApiResponse {
  bool error;

  int code = Codes.connectionFailed;

  List<String> messages;

  Map<String, dynamic>? data;

  List<dynamic>? arrayData;

  Map<String, dynamic>? values;

  @JsonKey(ignore: true)
  int httpStatusCode = 200;

  ApiResponse({
    this.error = true,
    this.code = Codes.connectionFailed,
    this.messages = const [],
    this.data,
    this.arrayData,
    this.values,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) => _$ApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);
}
