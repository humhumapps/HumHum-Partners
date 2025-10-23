// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'defined_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DefinedLocation _$DefinedLocationFromJson(Map json) => DefinedLocation(
      placeId: json['PlaceId'] as String?,
      name: json['Name'] as String?,
      location: const LatLngConverter().fromJson(json['Location'] as List),
      address: json['Address'] as String?,
      image: json['Image'] as String?,
    );

Map<String, dynamic> _$DefinedLocationToJson(DefinedLocation instance) =>
    <String, dynamic>{
      'PlaceId': instance.placeId,
      'Name': instance.name,
      'Location': const LatLngConverter().toJson(instance.location),
      'Address': instance.address,
      'Image': instance.image,
    };
