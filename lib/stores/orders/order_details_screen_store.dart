import 'package:humhum_partner/models/api/employee_order_details.dart';
import 'package:mobx/mobx.dart';

part 'order_details_screen_store.g.dart';

class OrderDetailsScreenStore = OrderDetailsScreenBase
    with _$OrderDetailsScreenStore;

abstract class OrderDetailsScreenBase with Store {
  @observable
  bool isConnecting;

  @observable
  EmployeeOrderDetails? orderDetails;

  OrderDetailsScreenBase(this.isConnecting);

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setOrderDetails(EmployeeOrderDetails orderDetails) {
    this.orderDetails = orderDetails;
  }
}
