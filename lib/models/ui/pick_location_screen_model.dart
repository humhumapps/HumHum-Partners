import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_partner/misc/lat_lng_json_converter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pick_location_screen_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
@LatLngConverter()
class PickLocationScreenModel {
  final String pickerTitle;

  final LatLng initialLocation;

  PickLocationScreenModel(this.pickerTitle, this.initialLocation);

  factory PickLocationScreenModel.fromJson(Map<String, dynamic> json) => _$PickLocationScreenModelFromJson(json);

  Map<String, dynamic> toJson() => _$PickLocationScreenModelToJson(this);
}
