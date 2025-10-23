import 'package:json_annotation/json_annotation.dart';

part 'display_image_screen_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class DisplayImageScreenModel {
  final String title;

  final String imageUrl;

  DisplayImageScreenModel(this.title, this.imageUrl);

  factory DisplayImageScreenModel.fromJson(Map<String, dynamic> json) => _$DisplayImageScreenModelFromJson(json);

  Map<String, dynamic> toJson() => _$DisplayImageScreenModelToJson(this);
}
