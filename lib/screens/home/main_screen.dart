import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/app.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/screens/home/home_screen.dart';
import 'package:humhum_partner/services/account_api_service.dart';
import 'package:humhum_partner/services/profile_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/widgets/generic/bordered_container.dart';
import 'package:url_launcher/url_launcher.dart';

class MainScreen extends StatefulWidget {
  final Employee model;

  MainScreen(Map<String, dynamic> json, {Key? key})
      : model = Employee.fromJson(json),
        super(key: key);

  @override
  _MainScreen createState() => _MainScreen();
}

class _MainScreen extends State<MainScreen>
    with
        AutomaticKeepAliveClientMixin<MainScreen>,
        RestorationMixin<MainScreen> {
  late AppTr _appTr;

  late final _profileApiService = GetIt.instance.get<ProfileApiService>();
  late final _accountApiService = GetIt.instance.get<AccountApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _homeScreenKey = GlobalKey<HomeScreenState>();

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return WillPopScope(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
            statusBarColor: Theme.of(context).primaryColorDark,
            statusBarBrightness: Theme.of(context).brightness,
            statusBarIconBrightness: Brightness.light),
        child: SafeArea(
          child: Scaffold(
            key: _scaffoldKey,
            appBar: AppBar(
              title: TextButton.icon(
                icon: const Icon(Icons.translate, color: Colors.white),
                label: Text(
                  _appTr.text("change_language"),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
                onPressed: () async {
                  final languageCode =
                      Utils.isCurrentLanguage(Const.arabic, context)
                          ? Const.english
                          : Const.arabic;

                  HumHumPartnerApp.changeLanguage(context, languageCode);
                },
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.storefront, color: Colors.white),
                  onPressed: () {
                    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
                      Navigator.pop(context);
                    }

                    Navigator.restorablePushNamed(
                        context, Routes.productsScreen,
                        arguments: widget.model.toJson());
                  },
                ),
                IconButton(
                  icon:
                      const Icon(Icons.power_settings_new, color: Colors.white),
                  onPressed: () {
                    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
                      Navigator.pop(context);
                    }

                    _homeScreenKey?.currentState?.getBranches();
                  },
                ),
              ],
            ),
            drawer: getDrawer(),
            body: HomeScreen(
              0,
              widget.model,
              key: _homeScreenKey,
            ),
          ),
        ),
      ),
      onWillPop: () async {
        if (!Platform.isAndroid) {
          return true;
        }

        final ConfirmAction? result = await Utils.showConfirmationDialog(
            context, _appTr.text("app_name"), _appTr.text("confirm_app_exist"));

        if (result == ConfirmAction.accept) {
          try {
            await Const.appMethodChannel.invokeMethod("send_to_background");
          } catch (e) {
            debugPrint(e.toString());
          }
        }

        return false;
      },
    );
  }

  Drawer getDrawer() {
    return Drawer(
      child: Container(
        color: AppColors.backgroundColor,
        child: Observer(
          builder: (context) => ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: BorderedContainer(
                  borderWidth: 1,
                  borderColor: Colors.white,
                  child: CircleAvatar(
                    radius: 42,
                    child: widget.model.profilePhoto?.isNotEmpty == true
                        ? ClipOval(
                            child: CachedNetworkImage(
                              height: 84,
                              width: 84,
                              imageUrl: widget.model.profilePhoto!,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const Center(
                                  child:
                                      CircularProgressIndicator(value: null)),
                            ),
                          )
                        : const Icon(Icons.person,
                            size: 42, color: Colors.white),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 4, left: 16),
                child: Text(
                  widget.model.name,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.clip,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 16, left: 16),
                child: TextButton.icon(
                  icon: const Icon(Icons.translate, color: Colors.white),
                  label: Text(
                    _appTr.text("change_language"),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                  onPressed: () async => changeLanguage(),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: Text(_appTr.text("home")),
                onTap: () {
                  if (_scaffoldKey.currentState?.isDrawerOpen == true) {
                    Navigator.pop(context);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.storefront),
                title: Text(_appTr.text("products_title")),
                onTap: () {
                  if (_scaffoldKey.currentState?.isDrawerOpen == true) {
                    Navigator.pop(context);
                  }

                  Navigator.restorablePushNamed(context, Routes.productsScreen,
                      arguments: widget.model.toJson());
                },
              ),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(_appTr.text("my_profile")),
                onTap: () {
                  if (_scaffoldKey.currentState?.isDrawerOpen == true) {
                    Navigator.pop(context);
                  }

                  Navigator.restorablePushNamed(context, Routes.profileScreen,
                      arguments: widget.model.toJson());
                },
              ),
              ListTile(
                leading: const Icon(Icons.contact_support_outlined),
                title: Text(_appTr.text("technical_support")),
                onTap: () {
                  if (_scaffoldKey.currentState?.isDrawerOpen == true) {
                    Navigator.pop(context);
                  }

                  Navigator.restorablePushNamed(
                      context, Routes.technicalSupportScreen,
                      arguments: widget.model.toJson());
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: Text(_appTr.text("settings")),
                onTap: () {
                  if (_scaffoldKey.currentState?.isDrawerOpen == true) {
                    Navigator.pop(context);
                  }

                  Navigator.restorablePushNamed(context, Routes.settingsScreen,
                      arguments: widget.model.toJson());
                },
              ),
              ListTile(
                leading: const Icon(Icons.exit_to_app_outlined),
                title: Text(_appTr.text("log_out")),
                onTap: () async => signOut(),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(_appTr.text("our_accounts"),
                    textAlign: TextAlign.center,
                    style:
                        const TextStyle(color: AppColors.accent, fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16, left: 16, bottom: 16),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    BorderedContainer(
                      borderWidth: 2,
                      borderColor: Colors.white,
                      child: IconButton(
                        constraints: const BoxConstraints(),
                        iconSize: 14,
                        icon: const Icon(Fonts.snapchat),
                        onPressed: () async => launchAppUrl(
                            "https://www.snapchat.com/add/humhumapp"),
                      ),
                    ),
                    BorderedContainer(
                      borderWidth: 2,
                      borderColor: Colors.white,
                      child: IconButton(
                        constraints: const BoxConstraints(),
                        iconSize: 14,
                        icon: const Icon(Fonts.twitter),
                        onPressed: () async =>
                            launchAppUrl("https://twitter.com/humhumapp"),
                      ),
                    ),
                    BorderedContainer(
                      borderWidth: 2,
                      borderColor: Colors.white,
                      child: IconButton(
                        constraints: const BoxConstraints(),
                        iconSize: 14,
                        icon: const Icon(Fonts.facebook),
                        onPressed: () async =>
                            launchAppUrl("https://www.facebook.com/humhumapp"),
                      ),
                    ),
                    BorderedContainer(
                      borderWidth: 2,
                      borderColor: Colors.white,
                      child: IconButton(
                        constraints: const BoxConstraints(),
                        iconSize: 14,
                        icon: const Icon(Fonts.instagram),
                        onPressed: () async =>
                            launchAppUrl("https://www.instagram.com/humhumapp"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> launchAppUrl(String url) async {
    try {
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> changeLanguage() async {
    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.pop(context);
    }

    Utils.showProgressDialog(context, null);

    final languageCode = Utils.isCurrentLanguage(Const.arabic, context)
        ? Const.english
        : Const.arabic;

    ApiResponse apiResponse = await _profileApiService.changeLanguage(
        uid: widget.model.uid, language: languageCode);

    Navigator.pop(context);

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

    HumHumPartnerApp.changeLanguage(context, languageCode);
  }

  Future<void> signOut() async {
    Navigator.pop(context);

    final ConfirmAction? result = await Utils.showConfirmationDialog(
        context, "app_name", "confirm_sign_out");

    if (result != ConfirmAction.accept) {
      return;
    }

    Utils.showProgressDialog(context, "signing_out");

    final ApiResponse apiResponse =
        await _accountApiService.signOut(uid: widget.model.uid);

    if (apiResponse.error) {
      final bool shouldSignOut = Utils.shouldSignOut(apiResponse.code);

      if (!shouldSignOut) {
        Navigator.pop(context);
      }

      final errorMessage =
          Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
      await Utils.showAlert(context, "app_name", errorMessage);

      if (!shouldSignOut) {
        return;
      }
    }

    final sessionService = GetIt.instance.get<SessionService>();

    await sessionService.signOut();

    Navigator.pop(context);

    Navigator.restorablePushNamedAndRemoveUntil(
        context, Routes.loginScreen, (route) => false);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.mainScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}
}
