import 'package:mobx/mobx.dart';

part 'profile_screen_state_store.g.dart';

class ProfileScreenStore = ProfileScreenBase with _$ProfileScreenStore;

abstract class ProfileScreenBase with Store {
  @observable
  String? image;

  @observable
  bool isConnecting;

  @observable
  bool didChange;

  ProfileScreenBase({this.image, this.didChange = false, required this.isConnecting});

  @action
  void setImage(String? imagePath) {
    image = imagePath;
  }

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setDidChange(bool didChange) {
    this.didChange = didChange;
  }
}
