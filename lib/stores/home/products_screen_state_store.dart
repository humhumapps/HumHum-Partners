import 'package:collection/collection.dart';
import 'package:humhum_partner/models/api/branch_product_summary.dart';
import 'package:humhum_partner/models/api/branch_products_summary.dart';
import 'package:humhum_partner/models/api/branch_with_products_summary.dart';
import 'package:mobx/mobx.dart';

part 'products_screen_state_store.g.dart';

class ProductsScreenStore = ProductsScreenBase with _$ProductsScreenStore;

abstract class ProductsScreenBase with Store {
  @observable
  bool isConnecting;

  @observable
  bool didChange;

  @observable
  BranchWithProductsSummary? selectedBranch;

  ProductsScreenBase({
    this.didChange = false,
    required this.isConnecting,
  });

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setDidChange(bool didChange) {
    this.didChange = didChange;
  }

  @action
  void setSelectedBranch(BranchWithProductsSummary selectedBranch) {
    this.selectedBranch = selectedBranch;
  }

  @action
  void setProductCategoryAvailability(String id, bool availability) {
    final BranchProductsSummary? bp =
        selectedBranch?.products.firstWhereOrNull((bp) => bp.id == id);

    if (bp != null) {
      bp.isAvailable = availability;
      for (BranchProductSummary p in bp.products) {
        p.isAvailable = availability;
      }
    }
  }

  @action
  void setProductAvailability(
      String categoryId, String productId, bool availability) {
    selectedBranch?.products
        .firstWhereOrNull((bp) => bp.id == categoryId)
        ?.products
        .firstWhereOrNull((product) => product.id == productId)
        ?.isAvailable = availability;
  }
}
