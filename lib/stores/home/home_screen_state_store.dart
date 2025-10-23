import 'package:collection/collection.dart';
import 'package:humhum_partner/models/api/branch_availability_model.dart';
import 'package:mobx/mobx.dart';

part 'home_screen_state_store.g.dart';

class HomeScreenStore = HomeScreenBase with _$HomeScreenStore;

abstract class HomeScreenBase with Store {
  @observable
  List<BranchAvailabilityModel> branches = [];

  @observable
  bool isConnecting;

  HomeScreenBase({this.isConnecting = false});

  @action
  void setBranches(List<BranchAvailabilityModel> branches) {
    this.branches = branches;
  }

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void updateBranchAvailability(String id, bool availability) {
    branches.firstWhereOrNull((b) => b.id == id)?.isAvailable = availability;
  }
}
