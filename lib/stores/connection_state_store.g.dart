// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connection_state_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ConnectionStore on ConnectionBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'ConnectionBase.isConnecting', context: context);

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

  late final _$ConnectionBaseActionController =
      ActionController(name: 'ConnectionBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$ConnectionBaseActionController.startAction(
        name: 'ConnectionBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$ConnectionBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting}
    ''';
  }
}
