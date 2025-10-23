import 'package:json_annotation/json_annotation.dart';
import 'package:mobx/mobx.dart';

part 'sms_verification_screen_state_store.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class SmsVerificationScreenStore extends SmsVerificationScreenBase
    with _$SmsVerificationScreenStore {
  SmsVerificationScreenStore();

  factory SmsVerificationScreenStore.fromJson(Map<String, dynamic> json) =>
      _$SmsVerificationScreenStoreFromJson(json);

  Map<String, dynamic> toJson() => _$SmsVerificationScreenStoreToJson(this);
}

abstract class SmsVerificationScreenBase with Store {
  @observable
  bool isConnecting = false;

  @observable
  int remainingTime = 0;

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setRemainingTime(int remainingTime) {
    this.remainingTime = remainingTime;
  }
}
