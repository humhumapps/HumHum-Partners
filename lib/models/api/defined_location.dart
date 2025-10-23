import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_partner/misc/lat_lng_json_converter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'defined_location.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
@LatLngConverter()
class DefinedLocation {
  final String? placeId;

  final String? name;

  final LatLng location;

  final String? address;

  final String? image;

  DefinedLocation({
    required this.placeId,
    required this.name,
    required this.location,
    required this.address,
    required this.image,
  });

  factory DefinedLocation.fromJson(Map<String, dynamic> json) => _$DefinedLocationFromJson(json);

  Map<String, dynamic> toJson() => _$DefinedLocationToJson(this);
}
