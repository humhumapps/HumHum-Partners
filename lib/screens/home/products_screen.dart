import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/extensions/double_extensions.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/branch_product_model.dart';
import 'package:humhum_partner/models/api/branch_product_summary.dart';
import 'package:humhum_partner/models/api/branch_products_model.dart';
import 'package:humhum_partner/models/api/branch_products_summary.dart';
import 'package:humhum_partner/models/api/branch_with_products_summary.dart';
import 'package:humhum_partner/models/data/discount.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/services/stores_api_service.dart';
import 'package:humhum_partner/stores/home/products_screen_state_store.dart';
import 'package:sprintf/sprintf.dart';

class ProductsScreen extends StatefulWidget {
  final Employee employee;

  ProductsScreen(Map<String, dynamic> json, {Key? key})
      : employee = Employee.fromJson(json),
        super(key: key);

  @override
  State<ProductsScreen> createState() => _ProductsScreen();
}

class _ProductsScreen extends State<ProductsScreen>
    with
        AutomaticKeepAliveClientMixin<ProductsScreen>,
        RestorationMixin<ProductsScreen> {
  late AppTr _appTr;

  late final _storesApiService = GetIt.instance.get<StoresApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _store = ProductsScreenStore(isConnecting: true);

  List<BranchWithProductsSummary> _branches = [];

  @override
  void initState() {
    super.initState();

    getBranchesProducts();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    _appTr = AppTr.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).primaryColorDark,
          statusBarBrightness: Theme.of(context).brightness,
          statusBarIconBrightness: Brightness.light),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              _appTr.text("products_title"),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              Observer(
                builder: (context) => _store.isConnecting
                    ? const SizedBox(height: 0)
                    : IconButton(
                        icon: const Icon(Icons.refresh, size: 18),
                        onPressed: () async => getBranchesProducts(),
                      ),
              ),
            ],
          ),
          body: Container(
            color: Colors.black,
            child: Observer(
              builder: (context) => _store.isConnecting
                  ? const Center(child: CircularProgressIndicator(value: null))
                  : getUi(),
            ),
          ),
          bottomNavigationBar: Observer(
            builder: (context) => !_store.isConnecting &&
                    _store.didChange &&
                    _store.selectedBranch!.products.isNotEmpty
                ? ElevatedButton(
                    child: Text(_appTr.text("save")),
                    onPressed: () async => saveProducts(),
                  )
                : const SizedBox(height: 0),
          ),
        ),
      ),
    );
  }

  Widget getUi() {
    final bool isArabic = Utils.isCurrentLanguage(Const.arabic, context);

    return _store.selectedBranch == null
        ? const SizedBox(height: 0)
        : SingleChildScrollView(
            child: Observer(
              builder: (context) {
                final String? logoUrl = _store.selectedBranch?.store?.image;
                final String name = (isArabic
                        ? _store.selectedBranch?.store?.arabicName
                        : _store.selectedBranch?.store?.englishName) ??
                    "-";

                return Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      dense: false,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 8),
                      tileColor: AppColors.greyBackground,
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(26),
                        child: logoUrl?.endsWith("svg") == true
                            ? SvgPicture.network(
                                logoUrl!,
                                height: 52,
                                width: 52,
                                fit: BoxFit.cover,
                                placeholderBuilder: (context) => const Padding(
                                  padding: EdgeInsets.all(8),
                                  child: CircularProgressIndicator(value: null),
                                ),
                              )
                            : CachedNetworkImage(
                                imageUrl: logoUrl ?? "",
                                height: 52,
                                width: 52,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const Padding(
                                  padding: EdgeInsets.all(8),
                                  child: CircularProgressIndicator(value: null),
                                ),
                                errorWidget: (context, url, error) =>
                                    SvgPicture.asset(
                                  "images/app_logo.svg",
                                  height: 52,
                                  width: 52,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                      title: Text(
                        name,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(_store.selectedBranch?.address ?? "-"),
                      trailing: TextButton(
                          onPressed: () async =>
                              showBranchSelectionBottomSheet(),
                          child: Text(_appTr.text("change_branch"))),
                    ),
                    ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) =>
                            getBranchProductsUi(isArabic, index),
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 16),
                        itemCount: _store.selectedBranch!.products.length),
                  ],
                );
              },
            ),
          );
  }

  Widget getBranchProductsUi(bool isArabic, int index) {
    return ExpansionTile(
      initiallyExpanded: true,
      maintainState: true,
      title: Text(
          isArabic
              ? _store.selectedBranch!.products[index].categoryArabicName
              : _store.selectedBranch!.products[index].categoryEnglishName,
          maxLines: 2,
          style: const TextStyle(overflow: TextOverflow.fade)),
      trailing: Observer(
        builder: (context) => Switch(
          value: _store.selectedBranch!.products[index].isAvailable,
          onChanged: (value) {
            _store.setDidChange(true);

            _store.setProductCategoryAvailability(
                _store.selectedBranch!.products[index].id, value);

            setState(() {});
          },
          activeTrackColor: AppColors.accent,
          inactiveTrackColor: AppColors.darkGreyBackground,
          activeColor: Colors.white,
          inactiveThumbColor: Colors.white,
        ),
      ),
      controlAffinity: ListTileControlAffinity.leading,
      backgroundColor: const Color(0xFF161515),
      collapsedBackgroundColor: const Color(0xFF161515),
      tilePadding: const EdgeInsetsDirectional.only(start: 42, end: 16),
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, productIndex) => Observer(
              builder: (context) => getBranchProductUi(
                  isArabic,
                  _store.selectedBranch!.products[index].id,
                  _store
                      .selectedBranch!.products[index].products[productIndex])),
          itemCount: _store.selectedBranch!.products[index].products.length,
        )
      ],
    );
  }

  Widget getBranchProductUi(
      bool isArabic, String categoryId, BranchProductSummary branchProduct) {
    return SwitchListTile(
        title: getBranchProductTitleUi(isArabic, branchProduct),
        value: branchProduct.isAvailable,
        onChanged: (value) {
          _store.setDidChange(true);

          _store.setProductAvailability(categoryId, branchProduct.id, value);

          setState(() {});
        },
        activeTrackColor: AppColors.accent,
        inactiveTrackColor: AppColors.darkGreyBackground,
        activeColor: Colors.white,
        inactiveThumbColor: Colors.white);
  }

  Widget getBranchProductTitleUi(bool isArabic, BranchProductSummary product) {
    Widget priceUi;

    final double productPrice;

    if (product.price > 0) {
      productPrice = product.price;
    } else {
      final addons = product.addons?.where((addon) =>
          addon.isRequired &&
          addon.choices?.any((c) => c.activeByDefault) == true);

      productPrice = addons?.fold(0, (pricesSum, addon) {
            final choices = addon.choices?.where((c) => c.activeByDefault);

            final double choicesPrices = choices?.fold(
                    0, (choicesSum, c) => (choicesSum ?? 0) + c.price) ??
                0;
            return (pricesSum ?? 0) + addon.price + choicesPrices;
          }) ??
          0;
    }

    if (product.discount == null ||
        product.discount?.discountType == DiscountType.noDiscount) {
      priceUi = Text(
        sprintf(
          "%.2f %s",
          [productPrice, _appTr.text("currency_symbol")],
        ),
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF85EC85),
        ),
      );
    } else {
      final double discountValue = product.discount!.discountType ==
              DiscountType.value
          ? product.discount!.amount
          : (product.discount!.amount * productPrice / 100.00).roundDouble(2);

      final priceAfterDiscount = productPrice - discountValue;

      priceUi = Wrap(
        children: [
          Text(
            sprintf(
              "%.2f %s ",
              [productPrice, _appTr.text("currency_symbol")],
            ),
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF85EC85),
                decoration: TextDecoration.lineThrough,
                decorationThickness: 2),
          ),
          const SizedBox(width: 4),
          Text(
            sprintf(
              "%.2f %s ",
              [priceAfterDiscount, _appTr.text("currency_symbol")],
            ),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF85EC85),
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(isArabic ? product.arabicName : product.englishName,
            maxLines: 2, style: const TextStyle(overflow: TextOverflow.fade)),
        priceUi,
      ],
    );
  }

  Future<void> getBranchesProducts() async {
    _store.setIsConnecting(true);

    final ApiResponse apiResponse =
        await _storesApiService.getBranchesProducts(widget.employee.uid);

    _store.setIsConnecting(false);

    if (apiResponse.httpStatusCode == HttpStatus.unauthorized) {
      await _sessionService.signOut();

      Navigator.restorablePushNamedAndRemoveUntil(
          context, Routes.loginScreen, (route) => false);

      return;
    }

    if (apiResponse.error) {
      final errorMessage =
          Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
      await Utils.showAlert(context, "app_name", errorMessage);

      if (Utils.shouldSignOut(apiResponse.code)) {
        await _sessionService.signOut();

        Navigator.restorablePushNamedAndRemoveUntil(
            context, Routes.loginScreen, (route) => false);
      }

      return;
    }

    _branches = apiResponse.arrayData!
        .map((b) => BranchWithProductsSummary.fromJson(b))
        .toList();

    showBranchSelectionBottomSheet();
  }

  Future<void> showBranchSelectionBottomSheet() async {
    final bool isArabic = Utils.isCurrentLanguage(Const.arabic, context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: _store.selectedBranch != null,
      constraints: BoxConstraints(
          minHeight: 250, maxHeight: 0.5 * MediaQuery.of(context).size.height),
      builder: (BuildContext bc) {
        return WillPopScope(
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final String? logoUrl = _branches[index].store?.image;

                          final String name = (isArabic
                                  ? _branches[index].store?.arabicName
                                  : _branches[index].store?.englishName) ??
                              "-";

                          return RadioListTile<String?>(
                            groupValue: _store.selectedBranch?.id,
                            value: _branches[index].id,
                            onChanged: (value) {
                              Navigator.pop(context);

                              if (value == null) {
                                return;
                              }

                              final BranchWithProductsSummary? selectedBranch =
                                  _branches.firstWhereOrNull(
                                      (element) => element.id == value);

                              if (selectedBranch != null) {
                                _store.setDidChange(false);

                                _store.setSelectedBranch(selectedBranch);
                              }
                            },
                            controlAffinity: ListTileControlAffinity.trailing,
                            secondary: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: Container(
                                color: Colors.white,
                                height: 56,
                                width: 56,
                                padding: EdgeInsets.zero,
                                child: logoUrl?.endsWith("svg") == true
                                    ? SvgPicture.network(
                                        logoUrl!,
                                        height: 56,
                                        width: 56,
                                        fit: BoxFit.cover,
                                        placeholderBuilder: (context) =>
                                            Container(
                                          padding: const EdgeInsets.all(8),
                                          color: AppColors.primary,
                                          child:
                                              const CircularProgressIndicator(
                                                  value: null),
                                        ),
                                      )
                                    : CachedNetworkImage(
                                        imageUrl: logoUrl ?? "",
                                        height: 56,
                                        width: 56,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            Container(
                                          padding: const EdgeInsets.all(8),
                                          color: AppColors.primary,
                                          child:
                                              const CircularProgressIndicator(
                                                  value: null),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Container(
                                          padding: const EdgeInsets.all(4),
                                          color: AppColors.primary,
                                          height: 56,
                                          width: 56,
                                          child: SvgPicture.asset(
                                            "images/app_logo.svg",
                                            height: 56,
                                            width: 56,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                            title: Text(name, overflow: TextOverflow.fade),
                            subtitle: Text(_branches[index].address,
                                overflow: TextOverflow.fade),
                            activeColor: AppColors.accent,
                          );
                        },
                        separatorBuilder: (context, index) => const Divider(),
                        itemCount: _branches.length),
                  ],
                ),
              ),
            ),
          ),
          onWillPop: () async => _store.selectedBranch != null,
        );
      },
    );
  }

  Future<void> saveProducts() async {
    if (_store.selectedBranch?.products.isEmpty == true) {
      return;
    }

    _store.setIsConnecting(true);

    final List<BranchProductsModel> branchProducts = List.generate(
      _store.selectedBranch!.products.length,
      (index) => BranchProductsModel(
        _store.selectedBranch!.products[index].id,
        List.generate(
          _store.selectedBranch!.products[index].products.length,
          (productIndex) => BranchProductModel(
              _store.selectedBranch!.products[index].products[productIndex].id,
              _store.selectedBranch!.products[index].products[productIndex]
                  .isAvailable),
        ),
        _store.selectedBranch!.products[index].isAvailable,
      ),
    );

    final ApiResponse apiResponse = await _storesApiService.saveBranchProducts(
        _store.selectedBranch!.id, branchProducts, widget.employee.uid);

    _store.setIsConnecting(false);

    if (apiResponse.httpStatusCode == HttpStatus.unauthorized) {
      await _sessionService.signOut();

      Navigator.restorablePushNamedAndRemoveUntil(
          context, Routes.loginScreen, (route) => false);

      return;
    }

    if (apiResponse.error) {
      final errorMessage =
          Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
      await Utils.showAlert(context, "app_name", errorMessage);

      if (Utils.shouldSignOut(apiResponse.code)) {
        await _sessionService.signOut();

        Navigator.restorablePushNamedAndRemoveUntil(
            context, Routes.loginScreen, (route) => false);
      }

      return;
    }

    _store.setDidChange(false);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.productsScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}
}
