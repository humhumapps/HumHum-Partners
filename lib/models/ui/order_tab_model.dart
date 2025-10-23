import 'package:humhum_partner/models/data/employee.dart';

class OrderTabModel {
  final Employee employee;

  final void Function(int index) changeTabCallback;

  OrderTabModel(this.employee, this.changeTabCallback);
}
