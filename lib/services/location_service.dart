import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_webservice/geocoding.dart';
import 'package:google_maps_webservice/places.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  Future<bool> checkLocationServiceAndPermission(BuildContext context) async {
    final isEnabled = await Geolocator.isLocationServiceEnabled();

    if (!isEnabled) {
      final ConfirmAction? shouldOpenSettings =
          await Utils.showConfirmationDialog(context, "app_name", "turn_on_location", positiveButton: "open_settings");

      if (shouldOpenSettings == ConfirmAction.accept) {
        await Geolocator.openLocationSettings();
      }

      return false;
    }

    final status = await Permission.location.status;

    if (status == PermissionStatus.granted) {
      return true;
    } else if (status != PermissionStatus.permanentlyDenied) {
      final isGranted = await Permission.location.request() == PermissionStatus.granted;

      return isGranted;
    }

    final ConfirmAction? result = await Utils.showConfirmationDialog(context, "app_name", "location_permission_prompt",
        positiveButton: "open_settings");

    if (result != ConfirmAction.accept) {
      return false;
    }

    await Geolocator.openAppSettings();

    return false;
  }

  Future<LatLng?> getCurrentLocation() async {
    try {
      final Position? currentLocation = await Geolocator.getCurrentPosition(forceAndroidLocationManager: true);

      if (currentLocation != null) return LatLng(currentLocation.latitude, currentLocation.longitude);
    } catch (e) {
      debugPrint(e.toString());

      try {
        final Position? lastKnownLocation = await Geolocator.getLastKnownPosition(forceAndroidLocationManager: true);

        if (lastKnownLocation != null) return LatLng(lastKnownLocation.latitude, lastKnownLocation.longitude);
      } catch (e) {
        debugPrint(e.toString());
      }
    }

    if (Data.userLocation != null) {
      return Data.userLocation;
    }
  }

  LatLngBounds boundsFromLatLngList(List<LatLng> list) {
    assert(list.isNotEmpty);
    double? x0, x1, y0, y1;
    for (LatLng latLng in list) {
      if (x0 == null) {
        x0 = x1 = latLng.latitude;
        y0 = y1 = latLng.longitude;
      } else {
        if (latLng.latitude > x1!) x1 = latLng.latitude;
        if (latLng.latitude < x0) x0 = latLng.latitude;
        if (latLng.longitude > y1!) y1 = latLng.longitude;
        if (latLng.longitude < y0!) y0 = latLng.longitude;
      }
    }
    return LatLngBounds(northeast: LatLng(x1!, y1!), southwest: LatLng(x0!, y0!));
  }

  Future<GeocodingResult?> getAddress(LatLng location) async {
    try {
      final geocodingService = GoogleMapsGeocoding(apiKey: Const.googleDirectionsAndGeocodingApiKey);

      final GeocodingResponse response = await geocodingService
          .searchByLocation(Location(lat: location.latitude, lng: location.longitude), language: Data.language);

      if (response.isOkay && response.results.isNotEmpty) {
        return response.results.first;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<PlacesDetailsResponse?> getDetailsByPlaceId(String placeId) async {
    try {
      final placesService = GoogleMapsPlaces(apiKey: Const.googleDirectionsAndGeocodingApiKey);

      final PlacesDetailsResponse placeDetails = await placesService.getDetailsByPlaceId(placeId);

      return placeDetails;
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
