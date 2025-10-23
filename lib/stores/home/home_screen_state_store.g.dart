// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_screen_state_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeScreenStore on HomeScreenBase, Store {
  late final _$branchesAtom =
      Atom(name: 'HomeScreenBase.branches', context: context);

  @override
  List<BranchAvailabilityModel> get branches {
    _$branchesAtom.reportRead();
    return super.branches;
  }

  @override
  set branches(List<BranchAvailabilityModel> value) {
    _$branchesAtom.reportWrite(value, super.branches, () {
      super.branches = value;
    });
  }

  late final _$isConnectingAtom =
      Atom(name: 'HomeScreenBase.isConnecting', context: context);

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

  late final _$HomeScreenBaseActionController =
      ActionController(name: 'HomeScreenBase', context: context);

  @override
  void setBranches(List<BranchAvailabilityModel> branches) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setBranches');
    try {
      return super.setBranches(branches);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateBranchAvailability(String id, bool availability) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.updateBranchAvailability');
    try {
      return super.updateBranchAvailability(id, availability);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
branches: ${branches},
isConnecting: ${isConnecting}
    ''';
  }
}
