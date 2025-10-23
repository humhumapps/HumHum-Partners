import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/src/iterable_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/employee_order_details.dart';
import 'package:humhum_partner/models/api/order_status.dart';
import 'package:humhum_partner/models/data/cart_product.dart';
import 'package:humhum_partner/models/data/cart_product_addon.dart';
import 'package:humhum_partner/models/data/cart_product_addon_choice.dart';
import 'package:humhum_partner/models/data/product_addon_type.dart';
import 'package:humhum_partner/models/ui/order_details_screen_model.dart';
import 'package:humhum_partner/services/orders_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/orders/order_details_screen_store.dart';
import 'package:humhum_partner/widgets/generic/counter_widget.dart';
import 'package:humhum_partner/widgets/generic/elapsed_time_text_widget.dart';
import 'package:sprintf/sprintf.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderDetailsScreen extends StatefulWidget {
  final OrderDetailsScreenModel model;

  OrderDetailsScreen(Map<String, dynamic> json, {Key? key})
      : model = OrderDetailsScreenModel.fromJson(json),
        super(key: key);

  @override
  _OrderDetailsScreen createState() => _OrderDetailsScreen();
}

class _OrderDetailsScreen extends State<OrderDetailsScreen>
    with
        AutomaticKeepAliveClientMixin<OrderDetailsScreen>,
        RestorationMixin<OrderDetailsScreen> {
  static const orderDetailsScreenMethodChannel =
      MethodChannel("com.humhum.partner/order_details_screen_method_channel");

  late AppTr _appTr;

  late final _ordersApiService = GetIt.instance.get<OrdersApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _store = OrderDetailsScreenStore(false);

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    orderDetailsScreenMethodChannel.setMethodCallHandler((call) async {
      if (call.method == "app_will_enter_foreground" ||
          call.method == "update_state_event") {
        getOrderDetails();
      }
    });

    getOrderDetails();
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
              _appTr.text("order_details"),
              style: const TextStyle(fontSize: 14),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              Observer(builder: (context) {
                final bool statusCheck =
                    _store.orderDetails?.orderStatus == OrderStatus.accepted ||
                        _store.orderDetails?.orderStatus ==
                            OrderStatus.captainPickedUp;

                final isCallAvailable =
                    _store.orderDetails?.captain?.mobileNumber.isNotEmpty ==
                        true;

                return statusCheck && isCallAvailable && !_store.isConnecting
                    ? IconButton(
                        icon: const Icon(
                          Icons.call,
                          color: AppColors.accent,
                        ),
                        onPressed: () async {
                          try {
                            final phoneNumber =
                                "tel://+${_store.orderDetails!.captain?.mobileNumber}";

                            launch(phoneNumber);
                          } catch (e) {
                            debugPrint(e.toString());
                          }
                        })
                    : const SizedBox(height: 0);
              }),
              Observer(
                builder: (context) => _store.isConnecting
                    ? const SizedBox(height: 0)
                    : IconButton(
                        icon: const Icon(Icons.refresh, color: Colors.white),
                        onPressed: () async => getOrderDetails(),
                      ),
              ),
            ],
          ),
          body: Container(
            color: AppColors.primary,
            child: Observer(
              builder: (context) => _store.isConnecting
                  ? const Center(child: CircularProgressIndicator(value: null))
                  : SingleChildScrollView(
                      controller: _scrollController,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: getUi(),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getUi() {
    if (_store.orderDetails == null) {
      return Center(
        child: Text(
          _appTr.text("error_order_details"),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "${_appTr.text("order_number")}: ${_store.orderDetails!.serialNumber}",
            style: const TextStyle(color: AppColors.greyTextColor),
          ),
        ),
        if (_store.orderDetails!.orderStatus == OrderStatus.confirmed ||
            _store.orderDetails!.orderStatus == OrderStatus.captainPickedUp)
          ListTile(
            leading: Text(
              _appTr.text("order_time"),
              style: const TextStyle(color: AppColors.greyTextColor),
            ),
            trailing: _store.orderDetails?.confirmationTime != null
                ? ElapsedTimeTextWidget(
                    dateTime: _store.orderDetails!.confirmationTime!,
                    textStyle: const TextStyle(color: AppColors.greyTextColor),
                  )
                : const Text(
                    "-",
                    style: TextStyle(color: AppColors.greyTextColor),
                  ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          ),
        ListTile(
          leading: CircleAvatar(
            radius: 28,
            child:
                _store.orderDetails?.captain?.profilePhoto?.isNotEmpty != true
                    ? const Icon(Icons.person, size: 28)
                    : null,
            backgroundColor: const Color(0xFFEDEAE6),
            backgroundImage: () {
              ImageProvider? imageProvider;

              try {
                final imageUrl = _store.orderDetails!.captain!.profilePhoto!;

                imageProvider = CachedNetworkImageProvider(imageUrl);
              } catch (e) {
                debugPrint(e.toString());
              }

              return imageProvider;
            }.call(),
          ),
          title: Text(
            _appTr.text("driver_name"),
            style: const TextStyle(color: AppColors.greyTextColor),
          ),
          subtitle: Text(
            _store.orderDetails?.captain?.name ?? "-",
            style:
                const TextStyle(color: AppColors.greyTextColor, fontSize: 14),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        const SizedBox(height: 16),
        ListTile(
          leading: Text(
            _appTr.text("driver_total_trips"),
            style: const TextStyle(color: AppColors.greyTextColor),
          ),
          trailing: Text(
            _store.orderDetails?.captain?.ordersCount != null
                ? "${_store.orderDetails?.captain?.ordersCount}"
                : "-",
            style: const TextStyle(color: AppColors.greyTextColor),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        ListTile(
          leading: Text(
            _appTr.text("driver_rating"),
            style: const TextStyle(color: AppColors.greyTextColor),
          ),
          trailing: RatingBar.builder(
              itemSize: 18,
              minRating: 1,
              allowHalfRating: true,
              ignoreGestures: true,
              initialRating: _store.orderDetails!.captain?.rating ?? 0,
              itemBuilder: (context, index) => const Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
              onRatingUpdate: (_) => {}),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        getStatusWidget(),
        const SizedBox(height: 16),
        ListTile(
          title: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(_appTr.text("from")),
              const SizedBox(width: 24),
              Expanded(
                child: Text(
                  _store.orderDetails?.pickUpLocation.address ?? "—",
                  style: const TextStyle(
                      color: AppColors.greyTextColor, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 32),
          onTap: () => {},
        ),
        const SizedBox(height: 8),
        getProductsUi(),
        ListTile(
          leading: Text(
            _appTr.text("total"),
            style: const TextStyle(color: Color(0xFF85EC85)),
          ),
          trailing: Text(
            sprintf("%.2f %s", [
              _store.orderDetails!.productsPrice,
              _appTr.text("currency_symbol")
            ]),
            style: const TextStyle(color: Color(0xFF85EC85)),
          ),
          contentPadding: const EdgeInsetsDirectional.only(start: 42, end: 42),
        ),
      ],
    );
  }

  Widget getProductsUi() {
    Widget uiWidget;

    if (_store.orderDetails!.cart?.isNotEmpty != true) {
      uiWidget = Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          constraints:
              const BoxConstraints(minHeight: 90, minWidth: double.infinity),
          decoration: BoxDecoration(
              border: Border.all(color: const Color(0x17EAE805)),
              borderRadius: BorderRadius.circular(8)),
          child: Text(
            _store.orderDetails!.products ?? "",
            style: const TextStyle(color: Color(0xFFAFAFAF)),
          ),
        ),
      );
    } else {
      final bool isArabic = Utils.isCurrentLanguage(Const.arabic, context);

      final int count = _store.orderDetails!.cart
              ?.fold(0, (sum, item) => (sum ?? 0) + item.count) ??
          0;

      uiWidget = ExpansionTile(
        initiallyExpanded: true,
        title: Text(_appTr.text("products")),
        trailing: Text("${count}X", style: const TextStyle(color: Colors.red)),
        controlAffinity: ListTileControlAffinity.leading,
        backgroundColor: const Color(0xFF161515),
        collapsedBackgroundColor: const Color(0xFF161515),
        tilePadding: const EdgeInsetsDirectional.only(start: 42, end: 16),
        children:
            List.generate(_store.orderDetails!.cart?.length ?? 0, (index) {
          final CartProduct product = _store.orderDetails!.cart![index];

          return getProductUi(isArabic, product);
        }),
      );
    }

    return uiWidget;
  }

  Widget getProductUi(bool isArabic, CartProduct product) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Material(
        color: AppColors.primary,
        child: InkWell(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        getProductImage(product),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 16),
                          child: Text(
                              isArabic
                                  ? product.arabicName
                                  : product.englishName,
                              overflow: TextOverflow.fade,
                              maxLines: 1,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text.rich(
                            TextSpan(
                                text: sprintf(
                                  "%.2f %s ",
                                  [
                                    product.price,
                                    _appTr.text("currency_symbol")
                                  ],
                                ),
                                style: const TextStyle(
                                    color: Color(0xFF85EC85), fontSize: 12),
                                children: [
                                  TextSpan(
                                    text: "${product.count}X ",
                                    style: const TextStyle(
                                        color: Colors.red, fontSize: 12),
                                  )
                                ]),
                          ),
                        ),
                        getProductDescriptionUi(isArabic, product),
                        if (product.note?.isNotEmpty == true)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(product.note!,
                                style: const TextStyle(color: Colors.red),
                                maxLines: 2,
                                overflow: TextOverflow.fade),
                          ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                if (product.addons?.isNotEmpty == true)
                  ...getAddonsUi(isArabic, product),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget getProductDescriptionUi(bool isArabic, CartProduct product) {
    if ((isArabic && product.arabicDescription?.isNotEmpty != true) ||
        (!isArabic && product.englishDescription?.isNotEmpty != true)) {
      return const SizedBox(height: 0);
    }

    return Padding(
      padding: const EdgeInsets.only(top: 4, right: 16, left: 16),
      child: Text(
          isArabic ? product.arabicDescription! : product.englishDescription!,
          overflow: TextOverflow.fade,
          maxLines: 1,
          style: const TextStyle(fontSize: 12)),
    );
  }

  Widget getProductImage(CartProduct product) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
          topRight: Radius.circular(12), topLeft: Radius.circular(12)),
      child: Container(
        height: 196,
        color: Colors.white,
        child: product.image.endsWith("svg")
            ? SvgPicture.network(
                product.image,
                fit: BoxFit.cover,
                placeholderBuilder: (context) => const Center(
                  child: CircularProgressIndicator(value: null),
                ),
              )
            : CachedNetworkImage(
                imageUrl: product.image,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(value: null),
                ),
                errorWidget: (context, url, error) => SvgPicture.asset(
                  "images/app_logo.svg",
                  fit: BoxFit.fitWidth,
                ),
              ),
      ),
    );
  }

  Widget getAddonWidget(bool isArabic, CartProductAddon addon) {
    Widget uiWidget = Container();

    switch (addon.addonType) {
      case ProductAddonType.singleChoice:
        uiWidget = Card(
          color: AppColors.primary,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: CheckboxListTile(
              controlAffinity: ListTileControlAffinity.trailing,
              activeColor: AppColors.accent,
              checkColor: AppColors.primary,
              tileColor: AppColors.primary,
              title: Text(isArabic ? addon.arabicName : addon.englishName,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              subtitle: addon.isPaid
                  ? Text(
                      sprintf("(+%.2f %s)",
                          [addon.price, _appTr.text("currency_symbol")]),
                      style: const TextStyle(fontSize: 12),
                    )
                  : null,
              value: addon.isSelected,
              onChanged: null,
            ),
          ),
        );
        break;
      case ProductAddonType.singleMultipleChoice:
        final List<CartProductAddonChoice> selectedChoices =
            addon.choices!.where((pa) => pa.isSelected).toList();

        uiWidget = Card(
          color: AppColors.primary,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Wrap(
              children: [
                Text(isArabic ? addon.arabicName : addon.englishName,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                addon.isPaid
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          sprintf("(+%.2f %s)",
                              [addon.price, _appTr.text("currency_symbol")]),
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      )
                    : const SizedBox(height: 8),
                ...List.generate(selectedChoices.length, (index) {
                  final CartProductAddonChoice choice = selectedChoices[index];

                  return RadioListTile<String>(
                    value: choice.id,
                    groupValue: addon.choices
                        ?.firstWhereOrNull((ac) => ac.isSelected)
                        ?.id,
                    controlAffinity: ListTileControlAffinity.trailing,
                    activeColor: AppColors.accent,
                    tileColor: AppColors.primary,
                    title: Wrap(
                      children: [
                        Text(isArabic ? choice.arabicName : choice.englishName,
                            style: const TextStyle(fontSize: 14)),
                        choice.isPaid
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4),
                                child: Text(
                                  sprintf("(+%.2f %s)", [
                                    choice.price,
                                    _appTr.text("currency_symbol")
                                  ]),
                                  style: const TextStyle(fontSize: 14),
                                ),
                              )
                            : const SizedBox(height: 8),
                      ],
                    ),
                    onChanged: null,
                  );
                }),
              ],
            ),
          ),
        );
        break;
      case ProductAddonType.numeric:
        uiWidget = Card(
          color: AppColors.primary,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: ListTile(
              tileColor: AppColors.primary,
              title: Text(isArabic ? addon.arabicName : addon.englishName,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              subtitle: addon.isPaid
                  ? Text(
                      sprintf("(+%.2f %s)",
                          [addon.price, _appTr.text("currency_symbol")]),
                      style: const TextStyle(fontSize: 12),
                    )
                  : null,
              trailing: CounterWidget(
                  addon.count,
                  addon.numericAddonMinimum ?? 0,
                  addon.numericAddonMaximum == 0
                      ? null
                      : addon.numericAddonMaximum,
                  null),
            ),
          ),
        );
        break;
      case ProductAddonType.multipleChoices:
        final List<CartProductAddonChoice> selectedChoices =
            addon.choices!.where((pa) => pa.isSelected).toList();

        uiWidget = Card(
          color: AppColors.primary,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Wrap(
              children: [
                Text(isArabic ? addon.arabicName : addon.englishName,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                addon.isPaid
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          sprintf("(+%.2f %s)",
                              [addon.price, _appTr.text("currency_symbol")]),
                          style: const TextStyle(fontSize: 16),
                        ),
                      )
                    : const SizedBox(height: 8),
                ...List.generate(selectedChoices.length, (index) {
                  final CartProductAddonChoice choice = selectedChoices[index];

                  return CheckboxListTile(
                    value: choice.isSelected,
                    controlAffinity: ListTileControlAffinity.trailing,
                    activeColor: AppColors.accent,
                    checkColor: AppColors.primary,
                    tileColor: AppColors.primary,
                    title: Wrap(
                      children: [
                        Text(isArabic ? choice.arabicName : choice.englishName,
                            style: const TextStyle(fontSize: 14)),
                        choice.isPaid
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4),
                                child: Text(
                                  sprintf("(+%.2f %s)", [
                                    choice.price,
                                    _appTr.text("currency_symbol")
                                  ]),
                                  style: const TextStyle(fontSize: 14),
                                ),
                              )
                            : const SizedBox(height: 8),
                      ],
                    ),
                    onChanged: null,
                  );
                }),
              ],
            ),
          ),
        );
        break;
      default:
        return const SizedBox(height: 0);
    }

    return uiWidget;
  }

  List<Widget> getAddonsUi(bool isArabic, CartProduct product) {
    List<Widget> addonsUi = [];

    for (int i = 0;
        i < product.addons!.where((a) => a.isSelected).length;
        i++) {
      final CartProductAddon addon = product.addons![i];

      if (addon.isSelected != true) {
        continue;
      }

      final Widget uiWidget = getAddonWidget(isArabic, addon);

      addonsUi.add(uiWidget);
    }

    return addonsUi;
  }

  Widget getStatusWidget() {
    String statusString;

    switch (_store.orderDetails!.orderStatus) {
      case OrderStatus.accepted:
        statusString = "preparing_order";
        break;
      case OrderStatus.captainPickedUp:
        statusString = "delivering_order";
        break;
      case OrderStatus.captainDroppedOff:
        statusString = "done";
        break;
      default:
        return const SizedBox(height: 0);
    }

    return ListTile(
      leading: Text(
        _appTr.text("order_status"),
        style: const TextStyle(color: AppColors.greyTextColor),
      ),
      trailing: Text(
        _appTr.text(statusString),
        style: const TextStyle(color: AppColors.accent),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  Future<void> getOrderDetails() async {
    _store.setIsConnecting(true);

    final ApiResponse apiResponse = await _ordersApiService.getOrderDetails(
        uid: widget.model.employee.uid, orderId: widget.model.order.id);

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

        return;
      }

      if (apiResponse.code == Codes.orderNotFound ||
          apiResponse.code == Codes.otherEmployeeOrder) {
        Navigator.restorablePushNamedAndRemoveUntil(
            context, Routes.mainScreen, (route) => false,
            arguments: widget.model.employee.toJson());

        return;
      }

      Navigator.pop(context);

      return;
    }

    _store.setOrderDetails(EmployeeOrderDetails.fromJson(apiResponse.data!));

    _store.setIsConnecting(false);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.orderDetailsScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  void dispose() {
    orderDetailsScreenMethodChannel.setMethodCallHandler(null);

    super.dispose();
  }
}
