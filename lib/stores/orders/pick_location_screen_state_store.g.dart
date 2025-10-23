// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pick_location_screen_state_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PickLocationScreenStore on PickLocationScreenBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'PickLocationScreenBase.isConnecting', context: context);

  @override
  bool get isConnecting {
    _$isConnectingAtom.reportRead();
    return super.isConnecting;
  }

  @override
  set isConnecting(bool value) {
    _$isConnectingAtom.reportWrite(value, super.isConnecting, () {
      super.isConnecting = value;
    });
  }

  late final _$selectedLocationAtom =
      Atom(name: 'PickLocationScreenBase.selectedLocation', context: context);

  @override
  LatLng? get selectedLocation {
    _$selectedLocationAtom.reportRead();
    return super.selectedLocation;
  }

  @override
  set selectedLocation(LatLng? value) {
    _$selectedLocationAtom.reportWrite(value, super.selectedLocation, () {
      super.selectedLocation = value;
    });
  }

  late final _$locationAddressAtom =
      Atom(name: 'PickLocationScreenBase.locationAddress', context: context);

  @override
  String? get locationAddress {
    _$locationAddressAtom.reportRead();
    return super.locationAddress;
  }

  @override
  set locationAddress(String? value) {
    _$locationAddressAtom.reportWrite(value, super.locationAddress, () {
      super.locationAddress = value;
    });
  }

  late final _$markerAtom =
      Atom(name: 'PickLocationScreenBase.marker', context: context);

  @override
  Marker? get marker {
    _$markerAtom.reportRead();
    return super.marker;
  }

  @override
  set marker(Marker? value) {
    _$markerAtom.reportWrite(value, super.marker, () {
      super.marker = value;
    });
  }

  late final _$currentMapTypeIndexAtom = Atom(
      name: 'PickLocationScreenBase.currentMapTypeIndex', context: context);

  @override
  int get currentMapTypeIndex {
    _$currentMapTypeIndexAtom.reportRead();
    return super.currentMapTypeIndex;
  }

  @override
  set currentMapTypeIndex(int value) {
    _$currentMapTypeIndexAtom.reportWrite(value, super.currentMapTypeIndex, () {
      super.currentMapTypeIndex = value;
    });
  }

  late final _$PickLocationScreenBaseActionController =
      ActionController(name: 'PickLocationScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$PickLocationScreenBaseActionController.startAction(
        name: 'PickLocationScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$PickLocationScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSelectedLocation(LatLng selectedLocation) {
    final _$actionInfo = _$PickLocationScreenBaseActionController.startAction(
        name: 'PickLocationScreenBase.setSelectedLocation');
    try {
      return super.setSelectedLocation(selectedLocation);
    } finally {
      _$PickLocationScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLocationAddress(String locationAddress) {
    final _$actionInfo = _$PickLocationScreenBaseActionController.startAction(
        name: 'PickLocationScreenBase.setLocationAddress');
    try {
      return super.setLocationAddress(locationAddress);
    } finally {
      _$PickLocationScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMarker(Marker marker) {
    final _$actionInfo = _$PickLocationScreenBaseActionController.startAction(
        name: 'PickLocationScreenBase.setMarker');
    try {
      return super.setMarker(marker);
    } finally {
      _$PickLocationScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCurrentMapTypeIndex(int currentMapTypeIndex) {
    final _$actionInfo = _$PickLocationScreenBaseActionController.startAction(
        name: 'PickLocationScreenBase.setCurrentMapTypeIndex');
    try {
      return super.setCurrentMapTypeIndex(currentMapTypeIndex);
    } finally {
      _$PickLocationScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
selectedLocation: ${selectedLocation},
locationAddress: ${locationAddress},
marker: ${marker},
currentMapTypeIndex: ${currentMapTypeIndex}
    ''';
  }
}
