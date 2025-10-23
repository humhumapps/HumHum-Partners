// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_screen_state_store.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginScreenStore _$LoginScreenStoreFromJson(Map json) => LoginScreenStore()
  ..isConnecting = json['IsConnecting'] as bool
  ..phoneNumber = json['PhoneNumber'] as String?
  ..password = json['Password'] as String?;

Map<String, dynamic> _$LoginScreenStoreToJson(LoginScreenStore instance) =>
    <String, dynamic>{
      'IsConnecting': instance.isConnecting,
      'PhoneNumber': instance.phoneNumber,
      'Password': instance.password,
    };

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LoginScreenStore on LoginScreenBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'LoginScreenBase.isConnecting', context: context);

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

  late final _$phoneNumberAtom =
      Atom(name: 'LoginScreenBase.phoneNumber', context: context);

  @override
  String? get phoneNumber {
    _$phoneNumberAtom.reportRead();
    return super.phoneNumber;
  }

  @override
  set phoneNumber(String? value) {
    _$phoneNumberAtom.reportWrite(value, super.phoneNumber, () {
      super.phoneNumber = value;
    });
  }

  late final _$passwordAtom =
      Atom(name: 'LoginScreenBase.password', context: context);

  @override
  String? get password {
    _$passwordAtom.reportRead();
    return super.password;
  }

  @override
  set password(String? value) {
    _$passwordAtom.reportWrite(value, super.password, () {
      super.password = value;
    });
  }

  late final _$LoginScreenBaseActionController =
      ActionController(name: 'LoginScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$LoginScreenBaseActionController.startAction(
        name: 'LoginScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$LoginScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPhoneNumber(String? phoneNumber) {
    final _$actionInfo = _$LoginScreenBaseActionController.startAction(
        name: 'LoginScreenBase.setPhoneNumber');
    try {
      return super.setPhoneNumber(phoneNumber);
    } finally {
      _$LoginScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPassword(String? password) {
    final _$actionInfo = _$LoginScreenBaseActionController.startAction(
        name: 'LoginScreenBase.setPassword');
    try {
      return super.setPassword(password);
    } finally {
      _$LoginScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
phoneNumber: ${phoneNumber},
password: ${password}
    ''';
  }
}
