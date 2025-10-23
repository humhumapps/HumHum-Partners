import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/models/ui/change_password_screen_model.dart';

class SettingsScreen extends StatefulWidget {
  final Employee employee;

  SettingsScreen(Map<String, dynamic> json, {Key? key})
      : employee = Employee.fromJson(json),
        super(key: key);

  @override
  _SettingsScreen createState() => _SettingsScreen();
}

class _SettingsScreen extends State<SettingsScreen>
    with
        AutomaticKeepAliveClientMixin<SettingsScreen>,
        RestorationMixin<SettingsScreen> {
  late AppTr _appTr;

  File? _profilePicture;

  bool dataHasChanged = false;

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
            appBar: AppBar(
              title: Text(
                _appTr.text("settings"),
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 18),
                onPressed: () => Navigator.maybePop(context),
              ),
            ),
            body: Container(
              padding: const EdgeInsets.only(top: 24, right: 32, left: 32),
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(right: 16, bottom: 16, left: 16),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        SizedBox(
                          height: 90,
                          width: 90,
                          child: CircleAvatar(
                            radius: 70,
                            backgroundColor: const Color(0xFFEDEAE6),
                            backgroundImage: () {
                              ImageProvider? imageProvider;

                              try {
                                if (_profilePicture != null) {
                                  imageProvider = FileImage(_profilePicture!);
                                } else if (widget
                                        .employee.profilePhoto?.isNotEmpty ==
                                    true) {
                                  imageProvider = CachedNetworkImageProvider(
                                      widget.employee.profilePhoto!);
                                }
                              } catch (e) {
                                debugPrint(e.toString());
                              }

                              return imageProvider;
                            }.call(),
                            child: widget.employee.profilePhoto?.isNotEmpty !=
                                        true &&
                                    _profilePicture == null
                                ? const Icon(Icons.person, size: 70)
                                : null,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                widget.employee.name,
                                style: const TextStyle(fontSize: 18),
                                overflow: TextOverflow.clip,
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.statusBarColor),
                  ListTile(
                    title: Text(_appTr.text("change_mobile_number")),
                    onTap: () => Navigator.restorablePushNamed(
                        context, Routes.changeMobileNumberScreen,
                        arguments: widget.employee.toJson()),
                  ),
                  const Divider(color: AppColors.statusBarColor),
                  ListTile(
                    title: Text(_appTr.text("change_password")),
                    onTap: () => Navigator.restorablePushNamed(
                        context, Routes.changePasswordScreen,
                        arguments:
                            ChangePasswordScreenModel(false, widget.employee)
                                .toJson()),
                  ),
                  const Divider(color: AppColors.statusBarColor),
                  ListTile(
                    title: Text(_appTr.text("terms_and_conditions")),
                    onTap: () => Navigator.restorablePushNamed(
                        context, Routes.termsAndConditionsScreen),
                  ),
                  const Divider(color: AppColors.statusBarColor),
                  ListTile(
                    title: Text(_appTr.text("privacy_policy")),
                    onTap: () => Navigator.restorablePushNamed(
                        context, Routes.privacyPolicyScreen),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      onWillPop: () async {
        if (dataHasChanged) {
          Navigator.restorablePushNamedAndRemoveUntil(
              context, Routes.mainScreen, (route) => false,
              arguments: widget.employee.toJson());

          return false;
        }

        return true;
      },
    );
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.settingsScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}
}
