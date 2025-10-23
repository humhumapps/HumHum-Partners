import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/branch_availability_model.dart';
import 'package:humhum_partner/models/api/branch_summary.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/models/ui/order_tab_model.dart';
import 'package:humhum_partner/screens/orders/ongoing_orders_screen.dart';
import 'package:humhum_partner/screens/orders/previous_orders_screen.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/services/stores_api_service.dart';
import 'package:humhum_partner/stores/home/home_screen_state_store.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreen extends StatefulWidget {
  final int homeTabIndex;
  final Employee employee;

  const HomeScreen(this.homeTabIndex, this.employee, {Key? key})
      : super(key: key);

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen>
    with
        AutomaticKeepAliveClientMixin<HomeScreen>,
        SingleTickerProviderStateMixin {
  static const homeScreenMethodChannel =
      MethodChannel("com.humhum.partner/home_screen_method_channel");

  late AppTr _appTr;

  late final _storesApiService = GetIt.instance.get<StoresApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  late TabController _controller;

  final _ongoingOrdersKey = GlobalKey<OngoingOrdersScreenState>();
  final _previousOrdersKey = GlobalKey<PreviousOrdersScreenState>();

  late final _store = HomeScreenStore();

  @override
  void initState() {
    super.initState();

    _controller = TabController(
        initialIndex: widget.homeTabIndex, length: 2, vsync: this);

    homeScreenMethodChannel.setMethodCallHandler((call) async {
      switch (call.method) {
        case "app_will_enter_foreground":
          _ongoingOrdersKey.currentState?.getData(true);

          _previousOrdersKey.currentState?.getData(true);
          return;
        case "update_state_event":
          break;
        default:
          return;
      }

      Map eventData = call.arguments as Map;

      switch (eventData["Event"]) {
        case Notifications.captainAcceptedOrderEvent:
          _controller.index = 0;

          _ongoingOrdersKey.currentState?.getData(true);
          break;
        default:
          _controller.index = 1;

          _ongoingOrdersKey.currentState?.getData(true);
          _previousOrdersKey.currentState?.getData(true);
          break;
      }
    });

    Permission.notification.status.then((notificationPermissionStatus) {
      if (notificationPermissionStatus != PermissionStatus.granted) {
        Permission.notification.request();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return DefaultTabController(
      initialIndex: widget.homeTabIndex,
      length: 2,
      child: Observer(builder: (context) {
        return _store.isConnecting
            ? const Center(
                child: CircularProgressIndicator(value: null),
              )
            : Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TabBar(
                    isScrollable: true,
                    controller: _controller,
                    tabs: [
                      Tab(text: _appTr.text("ongoing_orders")),
                      Tab(text: _appTr.text("previous_orders")),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _controller,
                      children: [
                        Observer(
                          builder: (context) => OngoingOrdersScreen(
                              OrderTabModel(widget.employee, changeTab),
                              key: _ongoingOrdersKey),
                        ),
                        Observer(
                          builder: (context) => PreviousOrdersScreen(
                              OrderTabModel(widget.employee, changeTab),
                              key: _previousOrdersKey),
                        ),
                      ],
                    ),
                  ),
/*                  SizedBox(
                    width: double.maxFinite,
                    child: ElevatedButton(
                      onPressed: () async => getBranches(),
                      child: Text(_appTr.text("branches_status")),
                    ),
                  ),*/
                ],
              );
      }),
    );
  }

  void changeTab(int index) {
    DefaultTabController.of(context)?.animateTo(index);

    switch (index) {
      case 0:
        _ongoingOrdersKey.currentState?.getData(true);
        break;
      case 1:
        _previousOrdersKey.currentState?.getData(true);
        break;
    }
  }

  Future<void> getBranches() async {
    _store.setIsConnecting(true);

    final ApiResponse apiResponse =
        await _storesApiService.getBranches(widget.employee.uid);

    _store.setIsConnecting(false);

    if (apiResponse.httpStatusCode == HttpStatus.unauthorized) {
      await _sessionService.signOut();

      Navigator.pop(context);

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

    List<BranchSummary> branches =
        apiResponse.arrayData!.map((b) => BranchSummary.fromJson(b)).toList();

    showBranchSelectionBottomSheet(branches);
  }

  Future<void> showBranchSelectionBottomSheet(
      List<BranchSummary> branches) async {
    final bool isArabic = Utils.isCurrentLanguage(Const.arabic, context);

    final branchesAvailability = branches
        .map((b) => BranchAvailabilityModel(b.id, b.isAvailable))
        .toList();

    _store.setBranches(branchesAvailability);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      builder: (BuildContext bc) {
        return SafeArea(
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter stateSetter) =>
                SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Observer(
                            builder: (context) => SwitchListTile(
                              secondary: ClipRRect(
                                borderRadius: BorderRadius.circular(28),
                                child: Container(
                                  color: Colors.white,
                                  height: 56,
                                  width: 56,
                                  padding: EdgeInsets.zero,
                                  child: branches[index]
                                          .store
                                          .image
                                          .endsWith("svg")
                                      ? SvgPicture.network(
                                          branches[index].store.image,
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
                                          imageUrl: branches[index].store.image,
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
                              title: Text(
                                  isArabic
                                      ? branches[index].store.arabicName
                                      : branches[index].store.englishName,
                                  overflow: TextOverflow.fade),
                              subtitle: Text(branches[index].address,
                                  overflow: TextOverflow.fade),
                              value: _store.branches[index].isAvailable,
                              onChanged: (value) {
                                _store.updateBranchAvailability(
                                    branches[index].id, value);

                                stateSetter(() {});
                              },
                              activeTrackColor: AppColors.accent,
                              inactiveTrackColor: AppColors.darkGreyBackground,
                              activeColor: Colors.white,
                              inactiveThumbColor: Colors.white,
                              controlAffinity: ListTileControlAffinity.trailing,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Divider(),
                        itemCount: _store.branches.length),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.maxFinite,
                      child: ElevatedButton(
                          onPressed: () async => updateBranchesAvailability(),
                          child: Text(_appTr.text("save"))),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> updateBranchesAvailability() async {
    Navigator.pop(context);

    _store.setIsConnecting(true);

    final ApiResponse apiResponse = await _storesApiService
        .updateBranchesAvailability(_store.branches, widget.employee.uid);

    _store.setIsConnecting(false);

    if (apiResponse.httpStatusCode == HttpStatus.unauthorized) {
      await _sessionService.signOut();

      Navigator.pop(context);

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
    }
  }

  @override
  Future<void> dispose() async {
    _controller.dispose();

    homeScreenMethodChannel.setMethodCallHandler(null);

    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;
}
