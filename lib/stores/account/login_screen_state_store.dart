import 'package:json_annotation/json_annotation.dart';
import 'package:mobx/mobx.dart';

part 'login_screen_state_store.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class LoginScreenStore extends LoginScreenBase with _$LoginScreenStore {
  LoginScreenStore();

  factory LoginScreenStore.fromJson(Map<String, dynamic> json) => _$LoginScreenStoreFromJson(json);

  Map<String, dynamic> toJson() => _$LoginScreenStoreToJson(this);
}

abstract class LoginScreenBase with Store {
  @observable
  bool isConnecting = false;

  @observable
  String? phoneNumber;

  @observable
  String? password;

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setPhoneNumber(String? phoneNumber) {
    this.phoneNumber = phoneNumber;
  }

  @action
  void setPassword(String? password) {
    this.password = password;
  }
}
