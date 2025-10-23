import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mobx/mobx.dart';

part 'pick_location_screen_state_store.g.dart';

class PickLocationScreenStore = PickLocationScreenBase with _$PickLocationScreenStore;

abstract class PickLocationScreenBase with Store {
  @observable
  bool isConnecting = false;

  @observable
  LatLng? selectedLocation;

  @observable
  String? locationAddress;

  String? placeId;

  String? name;

  String? image;

  @observable
  Marker? marker;

  @observable
  int currentMapTypeIndex = 0;

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setSelectedLocation(LatLng selectedLocation) {
    this.selectedLocation = selectedLocation;
  }

  @action
  void setLocationAddress(String locationAddress) {
    this.locationAddress = locationAddress;
  }

  @action
  void setMarker(Marker marker) {
    this.marker = marker;
  }

  @action
  void setCurrentMapTypeIndex(int currentMapTypeIndex) {
    this.currentMapTypeIndex = currentMapTypeIndex;
  }
}
