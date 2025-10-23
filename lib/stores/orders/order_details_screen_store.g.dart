// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details_screen_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$OrderDetailsScreenStore on OrderDetailsScreenBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'OrderDetailsScreenBase.isConnecting', context: context);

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

  late final _$orderDetailsAtom =
      Atom(name: 'OrderDetailsScreenBase.orderDetails', context: context);

  @override
  EmployeeOrderDetails? get orderDetails {
    _$orderDetailsAtom.reportRead();
    return super.orderDetails;
  }

  @override
  set orderDetails(EmployeeOrderDetails? value) {
    _$orderDetailsAtom.reportWrite(value, super.orderDetails, () {
      super.orderDetails = value;
    });
  }

  late final _$OrderDetailsScreenBaseActionController =
      ActionController(name: 'OrderDetailsScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$OrderDetailsScreenBaseActionController.startAction(
        name: 'OrderDetailsScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$OrderDetailsScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOrderDetails(EmployeeOrderDetails orderDetails) {
    final _$actionInfo = _$OrderDetailsScreenBaseActionController.startAction(
        name: 'OrderDetailsScreenBase.setOrderDetails');
    try {
      return super.setOrderDetails(orderDetails);
    } finally {
      _$OrderDetailsScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
orderDetails: ${orderDetails}
    ''';
  }
}
