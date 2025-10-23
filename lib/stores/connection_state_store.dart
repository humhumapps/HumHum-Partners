import 'package:mobx/mobx.dart';

part 'connection_state_store.g.dart';

class ConnectionStore = ConnectionBase with _$ConnectionStore;

abstract class ConnectionBase with Store {
  @observable
  bool isConnecting;

  ConnectionBase(this.isConnecting);

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }
}
