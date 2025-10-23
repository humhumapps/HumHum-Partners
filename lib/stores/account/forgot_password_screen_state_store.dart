import 'package:json_annotation/json_annotation.dart';
import 'package:mobx/mobx.dart';

part 'forgot_password_screen_state_store.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class ForgotPasswordScreenStore extends ForgotPasswordScreenStoreBase with _$ForgotPasswordScreenStore {
  ForgotPasswordScreenStore();

  factory ForgotPasswordScreenStore.fromJson(Map<String, dynamic> json) => _$ForgotPasswordScreenStoreFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordScreenStoreToJson(this);
}

abstract class ForgotPasswordScreenStoreBase with Store {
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
}
