import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_google_places/flutter_google_places.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_webservice/geocoding.dart';
import 'package:google_maps_webservice/places.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/defined_location.dart';
import 'package:humhum_partner/models/ui/pick_location_screen_model.dart';
import 'package:humhum_partner/services/location_service.dart';
import 'package:humhum_partner/stores/orders/pick_location_screen_state_store.dart';

class PickLocationScreen extends StatefulWidget {
  final PickLocationScreenModel model;

  PickLocationScreen(Map<String, dynamic> json, {Key? key})
      : model = PickLocationScreenModel.fromJson(json),
        super(key: key);

  @override
  _PickLocationScreen createState() => _PickLocationScreen();
}

class _PickLocationScreen extends State<PickLocationScreen>
    with AutomaticKeepAliveClientMixin<PickLocationScreen>, RestorationMixin<PickLocationScreen> {
  late AppTr _appTr;

  late final _locationService = GetIt.instance.get<LocationService>();

  late GoogleMapController _controller;

  final _store = PickLocationScreenStore();

  final mapTypes = [
    MapType.normal,
    MapType.satellite,
    MapType.terrain,
  ];

  @override
  void initState() {
    super.initState();

    final marker = Marker(
      markerId: const MarkerId("picked_location"),
      position: widget.model.initialLocation,
    );

    _store.setSelectedLocation(widget.model.initialLocation);

    _store.setMarker(marker);

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _store.setIsConnecting(true);

      final GeocodingResult? geocodingResult = await _locationService.getAddress(widget.model.initialLocation);

      if (geocodingResult != null && geocodingResult.formattedAddress != null) {
        _store.placeId = geocodingResult.placeId;
        _store.name = null;
        _store.image = null;
        _store.setLocationAddress(geocodingResult.formattedAddress!);
      }

      _store.setIsConnecting(false);
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).primaryColor,
          statusBarBrightness: Theme.of(context).brightness,
          statusBarIconBrightness: Brightness.light),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              widget.model.pickerTitle,
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Container(
            child: getUi(),
          ),
          floatingActionButton: Observer(
            builder: (context) => _store.isConnecting
                ? FloatingActionButton(
                    backgroundColor: AppColors.greyBackground,
                    child: const CircularProgressIndicator(value: null),
                    onPressed: () => {},
                  )
                : FloatingActionButton.extended(
                    backgroundColor: AppColors.appBarColor,
                    icon: const Icon(Icons.check, color: Colors.white),
                    label: Text(
                      _appTr.text("pick_location"),
                      style: const TextStyle(color: Colors.white),
                    ),
                    onPressed: () {
                      if (_store.selectedLocation == null || _store.locationAddress == null) {
                        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                          SnackBar(
                            content: Text(
                              _appTr.text("error_pick_location"),
                            ),
                          ),
                        );

                        return;
                      }

                      final result = DefinedLocation(
                          placeId: _store.placeId,
                          name: _store.name,
                          location: _store.selectedLocation!,
                          address: _store.locationAddress!,
                          image: _store.image);

                      Navigator.pop(context, result);
                    },
                  ),
          ),
        ),
      ),
    );
  }

  Widget getUi() {
    return Stack(
      children: [
        Observer(
          builder: (context) => GoogleMap(
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            mapType: mapTypes[_store.currentMapTypeIndex],
            markers: {
              if (_store.marker != null) _store.marker!,
            },
            initialCameraPosition: CameraPosition(
              target: widget.model.initialLocation,
              zoom: 14,
            ),
            onMapCreated: (controller) {
              _controller = controller;

              //_controller.setMapStyle(MapStyle().getStyle());
            },
            onCameraIdle: () async {
              if (_store.selectedLocation != null) setPinLocation(_store.selectedLocation!);
            },
            onCameraMove: (position) {
              final marker = Marker(
                markerId: const MarkerId("picked_location"),
                position: position.target,
              );

              _store.setSelectedLocation(position.target);

              _store.setMarker(marker);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            height: 72,
            alignment: AlignmentDirectional.topStart,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.27),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Observer(
                    builder: (context) => _store.isConnecting
                        ? const Center(child: CircularProgressIndicator(value: null))
                        : Text(_store.locationAddress ?? "-", overflow: TextOverflow.ellipsis),
                  ),
                ),
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.search, color: Colors.white),
                  onPressed: () async => getPrediction(),
                )
              ],
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FloatingActionButton(
              heroTag: null,
              mini: true,
              backgroundColor: AppColors.appBarColor,
              child: const Icon(Icons.location_searching, color: Colors.white),
              onPressed: () async => getCurrentLocation(),
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: FloatingActionButton(
            heroTag: null,
            mini: true,
            backgroundColor: AppColors.appBarColor,
            child: const Icon(Icons.layers, color: Colors.white),
            onPressed: () {
              final currentMapTypeIndex =
                  _store.currentMapTypeIndex < mapTypes.length - 1 ? _store.currentMapTypeIndex + 1 : 0;

              _store.setCurrentMapTypeIndex(currentMapTypeIndex);
            },
          ),
        )
      ],
    );
  }

  Future<void> setPinLocation(LatLng location) async {
    final marker = Marker(
      markerId: const MarkerId("picked_location"),
      position: location,
    );

    _store.setSelectedLocation(location);

    _store.setMarker(marker);

    _store.setIsConnecting(true);

    final GeocodingResult? geocodingResult = await _locationService.getAddress(location);

    if (geocodingResult != null && geocodingResult.formattedAddress != null) {
      _store.placeId = geocodingResult.placeId;
      _store.name = null;
      _store.image = null;
      _store.setLocationAddress(geocodingResult.formattedAddress!);
    }

    _store.setIsConnecting(false);
  }

  Future<void> getPrediction() async {
    final Prediction? predictionResult = await PlacesAutocomplete.show(
      context: context,
      apiKey: Const.googleApiKey,
      mode: Mode.overlay,
      hint: _appTr.text("search"),
      language: Data.language,
      strictbounds: false,
      types: [],
      components: [Component(Component.country, "sa")],
    );

    if (predictionResult == null || predictionResult.placeId == null) return;

    _store.setIsConnecting(true);

    final PlacesDetailsResponse? response = await _locationService.getDetailsByPlaceId(predictionResult.placeId!);

    if (response == null || response.status != "OK") {
      _store.setIsConnecting(false);

      await Utils.showAlert(context, "app_name", "error_connection");

      return;
    }

    final placeLocation = LatLng(response.result.geometry!.location.lat, response.result.geometry!.location.lng);

    _store.setSelectedLocation(placeLocation);

    _store.setLocationAddress(response.result.formattedAddress!);

    final marker = Marker(
      markerId: const MarkerId("picked_location"),
      position: placeLocation,
    );

    _store.setMarker(marker);

    _store.setIsConnecting(false);

    _controller.animateCamera(CameraUpdate.newLatLngZoom(placeLocation, 14));
  }

  Future<void> getCurrentLocation() async {
    _store.setIsConnecting(true);

    final LatLng? currentLocationPosition = await _locationService.getCurrentLocation();

    if (currentLocationPosition == null) {
      _store.setIsConnecting(false);

      await _locationService.checkLocationServiceAndPermission(context);

      return;
    }

    final currentLocation = LatLng(currentLocationPosition.latitude, currentLocationPosition.longitude);

    final GeocodingResult? geocodingResult = await _locationService.getAddress(currentLocation);

    if (geocodingResult?.formattedAddress == null) {
      _store.setIsConnecting(false);

      await Utils.showAlert(context, "app_name", "error_general");

      return;
    }

    _store.placeId = geocodingResult?.placeId;
    _store.name = null;
    _store.image = null;

    _store.setSelectedLocation(currentLocation);
    _store.setLocationAddress(geocodingResult!.formattedAddress!);

    final marker = Marker(
      markerId: const MarkerId("picked_location"),
      position: currentLocation,
    );

    _store.setMarker(marker);

    _store.setIsConnecting(false);

    _controller.animateCamera(CameraUpdate.newLatLngZoom(currentLocation, 14));
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.pickLocationScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }
}
