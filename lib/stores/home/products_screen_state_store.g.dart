// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_screen_state_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ProductsScreenStore on ProductsScreenBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'ProductsScreenBase.isConnecting', context: context);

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
      Atom(name: 'ProductsScreenBase.didChange', context: context);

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

  late final _$selectedBranchAtom =
      Atom(name: 'ProductsScreenBase.selectedBranch', context: context);

  @override
  BranchWithProductsSummary? get selectedBranch {
    _$selectedBranchAtom.reportRead();
    return super.selectedBranch;
  }

  @override
  set selectedBranch(BranchWithProductsSummary? value) {
    _$selectedBranchAtom.reportWrite(value, super.selectedBranch, () {
      super.selectedBranch = value;
    });
  }

  late final _$ProductsScreenBaseActionController =
      ActionController(name: 'ProductsScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$ProductsScreenBaseActionController.startAction(
        name: 'ProductsScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$ProductsScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDidChange(bool didChange) {
    final _$actionInfo = _$ProductsScreenBaseActionController.startAction(
        name: 'ProductsScreenBase.setDidChange');
    try {
      return super.setDidChange(didChange);
    } finally {
      _$ProductsScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSelectedBranch(BranchWithProductsSummary selectedBranch) {
    final _$actionInfo = _$ProductsScreenBaseActionController.startAction(
        name: 'ProductsScreenBase.setSelectedBranch');
    try {
      return super.setSelectedBranch(selectedBranch);
    } finally {
      _$ProductsScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setProductCategoryAvailability(String id, bool availability) {
    final _$actionInfo = _$ProductsScreenBaseActionController.startAction(
        name: 'ProductsScreenBase.setProductCategoryAvailability');
    try {
      return super.setProductCategoryAvailability(id, availability);
    } finally {
      _$ProductsScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setProductAvailability(
      String categoryId, String productId, bool availability) {
    final _$actionInfo = _$ProductsScreenBaseActionController.startAction(
        name: 'ProductsScreenBase.setProductAvailability');
    try {
      return super.setProductAvailability(categoryId, productId, availability);
    } finally {
      _$ProductsScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
didChange: ${didChange},
selectedBranch: ${selectedBranch}
    ''';
  }
}
