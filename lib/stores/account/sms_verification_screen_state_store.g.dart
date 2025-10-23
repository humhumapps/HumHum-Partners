// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_verification_screen_state_store.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SmsVerificationScreenStore _$SmsVerificationScreenStoreFromJson(Map json) =>
    SmsVerificationScreenStore()
      ..isConnecting = json['IsConnecting'] as bool
      ..remainingTime = json['RemainingTime'] as int;

Map<String, dynamic> _$SmsVerificationScreenStoreToJson(
        SmsVerificationScreenStore instance) =>
    <String, dynamic>{
      'IsConnecting': instance.isConnecting,
      'RemainingTime': instance.remainingTime,
    };

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SmsVerificationScreenStore on SmsVerificationScreenBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'SmsVerificationScreenBase.isConnecting', context: context);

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

  late final _$remainingTimeAtom =
      Atom(name: 'SmsVerificationScreenBase.remainingTime', context: context);

  @override
  int get remainingTime {
    _$remainingTimeAtom.reportRead();
    return super.remainingTime;
  }

  @override
  set remainingTime(int value) {
    _$remainingTimeAtom.reportWrite(value, super.remainingTime, () {
      super.remainingTime = value;
    });
  }

  late final _$SmsVerificationScreenBaseActionController =
      ActionController(name: 'SmsVerificationScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$SmsVerificationScreenBaseActionController
        .startAction(name: 'SmsVerificationScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$SmsVerificationScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setRemainingTime(int remainingTime) {
    final _$actionInfo = _$SmsVerificationScreenBaseActionController
        .startAction(name: 'SmsVerificationScreenBase.setRemainingTime');
    try {
      return super.setRemainingTime(remainingTime);
    } finally {
      _$SmsVerificationScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
remainingTime: ${remainingTime}
    ''';
  }
}
