// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_screen_state_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ProfileScreenStore on ProfileScreenBase, Store {
  late final _$imageAtom =
      Atom(name: 'ProfileScreenBase.image', context: context);

  @override
  String? get image {
    _$imageAtom.reportRead();
    return super.image;
  }

  @override
  set image(String? value) {
    _$imageAtom.reportWrite(value, super.image, () {
      super.image = value;
    });
  }

  late final _$isConnectingAtom =
      Atom(name: 'ProfileScreenBase.isConnecting', context: context);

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

  late final _$didChangeAtom =
      Atom(name: 'ProfileScreenBase.didChange', context: context);

  @override
  bool get didChange {
    _$didChangeAtom.reportRead();
    return super.didChange;
  }

  @override
  set didChange(bool value) {
    _$didChangeAtom.reportWrite(value, super.didChange, () {
      super.didChange = value;
    });
  }

  late final _$ProfileScreenBaseActionController =
      ActionController(name: 'ProfileScreenBase', context: context);

  @override
  void setImage(String? imagePath) {
    final _$actionInfo = _$ProfileScreenBaseActionController.startAction(
        name: 'ProfileScreenBase.setImage');
    try {
      return super.setImage(imagePath);
    } finally {
      _$ProfileScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$ProfileScreenBaseActionController.startAction(
        name: 'ProfileScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$ProfileScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDidChange(bool didChange) {
    final _$actionInfo = _$ProfileScreenBaseActionController.startAction(
        name: 'ProfileScreenBase.setDidChange');
    try {
      return super.setDidChange(didChange);
    } finally {
      _$ProfileScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
image: ${image},
isConnecting: ${isConnecting},
didChange: ${didChange}
    ''';
  }
}
