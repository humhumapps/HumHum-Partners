// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pick_location_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PickLocationScreenModel _$PickLocationScreenModelFromJson(Map json) =>
    PickLocationScreenModel(
      json['PickerTitle'] as String,
      const LatLngConverter().fromJson(json['InitialLocation'] as List),
    );

Map<String, dynamic> _$PickLocationScreenModelToJson(
        PickLocationScreenModel instance) =>
    <String, dynamic>{
      'PickerTitle': instance.pickerTitle,
      'InitialLocation':
          const LatLngConverter().toJson(instance.initialLocation),
    };
