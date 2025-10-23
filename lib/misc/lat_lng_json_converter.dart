import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:json_annotation/json_annotation.dart';

class LatLngConverter implements JsonConverter<LatLng, List<dynamic>> {
  const LatLngConverter();

  @override
  LatLng fromJson(List<dynamic> json) {
    return LatLng(json[0], json[1]);
  }

  @override
  List<dynamic> toJson(LatLng location) {
    return [location.latitude, location.longitude];
  }
}

class NullableLatLngConverter implements JsonConverter<LatLng?, List<dynamic>?> {
  const NullableLatLngConverter();

  @override
  LatLng? fromJson(List<dynamic>? json) {
    return json == null ? null : LatLng(json[0], json[1]);
  }

  @override
  List<dynamic>? toJson(LatLng? location) {
    return location == null ? null : [location.latitude, location.longitude];
  }
}
