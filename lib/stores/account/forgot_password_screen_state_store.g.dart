// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_screen_state_store.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordScreenStore _$ForgotPasswordScreenStoreFromJson(Map json) =>
    ForgotPasswordScreenStore()
      ..isConnecting = json['IsConnecting'] as bool
      ..phoneNumber = json['PhoneNumber'] as String?
      ..password = json['Password'] as String?;

Map<String, dynamic> _$ForgotPasswordScreenStoreToJson(
        ForgotPasswordScreenStore instance) =>
    <String, dynamic>{
      'IsConnecting': instance.isConnecting,
      'PhoneNumber': instance.phoneNumber,
      'Password': instance.password,
    };

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ForgotPasswordScreenStore on ForgotPasswordScreenStoreBase, Store {
  late final _$isConnectingAtom = Atom(
      name: 'ForgotPasswordScreenStoreBase.isConnecting', context: context);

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
      Atom(name: 'ForgotPasswordScreenStoreBase.phoneNumber', context: context);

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
      Atom(name: 'ForgotPasswordScreenStoreBase.password', context: context);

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

  late final _$ForgotPasswordScreenStoreBaseActionController =
      ActionController(name: 'ForgotPasswordScreenStoreBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$ForgotPasswordScreenStoreBaseActionController
        .startAction(name: 'ForgotPasswordScreenStoreBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$ForgotPasswordScreenStoreBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPhoneNumber(String? phoneNumber) {
    final _$actionInfo = _$ForgotPasswordScreenStoreBaseActionController
        .startAction(name: 'ForgotPasswordScreenStoreBase.setPhoneNumber');
    try {
      return super.setPhoneNumber(phoneNumber);
    } finally {
      _$ForgotPasswordScreenStoreBaseActionController.endAction(_$actionInfo);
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
