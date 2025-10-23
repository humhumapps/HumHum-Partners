import 'package:mobx/mobx.dart';

part 'splash_screen_state_store.g.dart';

class SplashScreenStore = SplashScreenBase with _$SplashScreenStore;

abstract class SplashScreenBase with Store {
  @observable
  bool didStop;

  SplashScreenBase(this.didStop);

  @action
  void setDidStop(bool didStop) {
    this.didStop = didStop;
  }
}
