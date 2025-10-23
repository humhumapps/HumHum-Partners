import 'dart:collection';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/src/iterable_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/extensions/double_extensions.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/order_summary.dart';
import 'package:humhum_partner/models/api/pagination_model.dart';
import 'package:humhum_partner/models/ui/order_details_screen_model.dart';
import 'package:humhum_partner/models/ui/order_tab_model.dart';
import 'package:humhum_partner/services/orders_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/connection_state_store.dart';
import 'package:humhum_partner/widgets/generic/height_sized_list_tile.dart';
import 'package:sprintf/sprintf.dart';

class OngoingOrdersScreen extends StatefulWidget {
  final OrderTabModel model;

  const OngoingOrdersScreen(this.model, {Key? key}) : super(key: key);

  @override
  OngoingOrdersScreenState createState() => OngoingOrdersScreenState();
}

class OngoingOrdersScreenState extends State<OngoingOrdersScreen>
    with AutomaticKeepAliveClientMixin {
  late AppTr _appTr;

  late final _ordersApiService = GetIt.instance.get<OrdersApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _store = ConnectionStore(false);

  PaginationModel<OrderSummary>? _model;
  final LinkedHashSet<OrderSummary> _allOrders = LinkedHashSet();

  @override
  void initState() {
    super.initState();

    getData(false);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return Scaffold(
      body: Container(
        color: Colors.black,
        child: Observer(
          builder: (context) => _store.isConnecting
              ? const Center(child: CircularProgressIndicator(value: null))
              : getUi(),
        ),
      ),
      floatingActionButton: Observer(
        builder: (context) => _store.isConnecting
            ? const SizedBox(height: 0)
            : FloatingActionButton(
                onPressed: () async => getData(true),
                heroTag: null,
                child: const Icon(Icons.refresh),
              ),
      ),
    );
  }

  Widget getUi() {
    return _allOrders.isEmpty ? getEmptyUi() : getOrdersUi();
  }

  Widget getEmptyUi() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 64),
          child: SvgPicture.asset(
            "images/no_orders_found.svg",
            fit: BoxFit.scaleDown,
          ),
        ),
        Text(
          _appTr.text("no_orders_found"),
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        )
      ],
    );
  }

  Widget getOrdersUi() {
    return NotificationListener<ScrollNotification>(
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 32, right: 8, bottom: 16, left: 8),
        itemBuilder: (context, index) {
          final order = _allOrders.elementAt(index);

          final String totalPrice = order.productsPrice.withoutTrailingZeros(2);

          return Card(
            color: AppColors.greyBackground,
            child: InkWell(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  HeightSizedListTile(
                    height: 96,
                    contentPadding: const EdgeInsets.all(8),
                    leading: ClipRRect(
                        borderRadius: BorderRadius.circular(32),
                        child: getPlaceImage(order)),
                    title: Text(
                      "${_appTr.text("order_number")}: ${order.serialNumber}",
                      style: const TextStyle(
                          color: Color(0xFF959595), fontSize: 12),
                    ),
                    trailing: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        getOrderElapsedTimeText(order),
                        const SizedBox(height: 4),
                        Text(_appTr.text("details"),
                            style: const TextStyle(
                                color: AppColors.accent, fontSize: 14)),
                      ],
                    ),
                    subtitle: Text(
                      sprintf("%s:\n%s %s", [
                        _appTr.text("total"),
                        totalPrice,
                        _appTr.text("currency_symbol"),
                      ]),
                      style: const TextStyle(
                          color: Color(0xFF85EC85), fontSize: 14),
                    ),
                    onTap: () => navigateToOrderDetailScreen(order),
                  ),
                ],
              ),
              onTap: () => navigateToOrderDetailScreen(order),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemCount: _allOrders.length,
      ),
      onNotification: (scrollInfo) {
        if (_store.isConnecting ||
            scrollInfo.metrics.pixels != scrollInfo.metrics.maxScrollExtent ||
            _allOrders.isEmpty ||
            _model?.notLastPage != true) {
          return false;
        }

        getData(false);

        return false;
      },
    );
  }

  void navigateToOrderDetailScreen(OrderSummary order) {
    Navigator.restorablePushNamed(context, Routes.orderDetailsScreen,
        arguments:
            OrderDetailsScreenModel(order, widget.model.employee).toJson());
  }

  Widget getPlaceImage(OrderSummary order) {
    if (order.pickUpLocation.image == null) {
      return Container(
        padding: const EdgeInsets.all(4),
        color: AppColors.primary,
        child: SvgPicture.asset("images/app_logo.svg"),
      );
    }

    String imageUrl = order.pickUpLocation.image!;

    if (imageUrl.endsWith("svg") == true) {
      return SvgPicture.network(
        imageUrl,
        height: 60,
        width: 60,
        fit: BoxFit.cover,
        placeholderBuilder: (context) =>
            SvgPicture.asset("images/app_logo.svg"),
      );
    } else {
      return CachedNetworkImage(
        imageUrl: imageUrl,
        height: 60,
        width: 60,
        fit: BoxFit.cover,
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(value: null),
        ),
        errorWidget: (context, url, error) =>
            SvgPicture.asset("images/app_logo.svg"),
      );
    }
  }

  Widget getOrderElapsedTimeText(OrderSummary order) {
    final Duration timeGap = DateTime.now().difference(
        (order.acceptanceTime ?? order.confirmationTime ?? order.startTime)
            .toLocal());

    final int totalSeconds = timeGap.inSeconds;

    final String durationText;

    if (totalSeconds <= 10) {
      //now
      durationText = _appTr.text("now");
    } else if (totalSeconds < 60) {
      //less than minute
      durationText = sprintf(_appTr.text("seconds_ago"), [totalSeconds]);
    } else if (totalSeconds < 60 * 60) {
      //minutes
      final int minutes = totalSeconds ~/ 60;
      durationText = sprintf(_appTr.text("minutes_ago"), [minutes]);
    } else {
      //hours
      final int hours = totalSeconds ~/ 60;
      durationText = sprintf(_appTr.text("hours_ago"), [hours]);
    }

    return Text(durationText,
        style: const TextStyle(color: AppColors.accent, fontSize: 12));
  }

  Future<void> getData(bool isRefreshing) async {
    _store.setIsConnecting(true);

    if (isRefreshing) {
      _model = null;

      _allOrders.clear();
    }

    int nextPage = (_model?.currentPage ?? 0) + 1;

    final ApiResponse apiResponse = await _ordersApiService.getOngoingOrders(
        nextPage, widget.model.employee.uid);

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

    try {
      _model = PaginationModel.fromJson(apiResponse.data!,
          (json) => OrderSummary.fromJson(json as Map<String, dynamic>));
    } catch (e) {
      debugPrint(e.toString());
    }

    if (_model?.data.isNotEmpty == true) {
      _allOrders.addAll(_model!.data);
    }
  }

  @override
  bool get wantKeepAlive => true;
}
