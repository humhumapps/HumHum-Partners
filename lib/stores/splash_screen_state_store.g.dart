// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splash_screen_state_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SplashScreenStore on SplashScreenBase, Store {
  late final _$didStopAtom =
      Atom(name: 'SplashScreenBase.didStop', context: context);

  @override
  bool get didStop {
    _$didStopAtom.reportRead();
    return super.didStop;
  }

  @override
  set didStop(bool value) {
    _$didStopAtom.reportWrite(value, super.didStop, () {
      super.didStop = value;
    });
  }

  late final _$SplashScreenBaseActionController =
      ActionController(name: 'SplashScreenBase', context: context);

  @override
  void setDidStop(bool didStop) {
    final _$actionInfo = _$SplashScreenBaseActionController.startAction(
        name: 'SplashScreenBase.setDidStop');
    try {
      return super.setDidStop(didStop);
    } finally {
      _$SplashScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
didStop: ${didStop}
    ''';
  }
}
