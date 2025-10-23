import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/update_user_model.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/services/profile_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/home/profile_screen_state_store.dart';
import 'package:humhum_partner/validators/email_validator.dart';
import 'package:humhum_partner/validators/required_validator.dart';
import 'package:humhum_partner/widgets/generic/constrained_vertical_scroll_view.dart';
import 'package:humhum_partner/widgets/generic/outlined_form_field.dart';

class ProfileScreen extends StatefulWidget {
  final Employee employee;

  ProfileScreen(Map<String, dynamic> json, {Key? key})
      : employee = Employee.fromJson(json),
        super(key: key);

  @override
  _ProfileScreen createState() => _ProfileScreen();
}

class _ProfileScreen extends State<ProfileScreen>
    with
        AutomaticKeepAliveClientMixin<ProfileScreen>,
        RestorationMixin<ProfileScreen> {
  late AppTr _appTr;

  late final _profileApiService = GetIt.instance.get<ProfileApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  final _store = ProfileScreenStore(isConnecting: false);
  final _model = UpdateUserModel();

  @override
  void initState() {
    super.initState();

    _model.name = _nameController.text = widget.employee.name;

    _model.email = widget.employee.email;
    _emailController.text = _model.email ?? "";

    _model.displayMobileNumber = widget.employee.mobileNumber;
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
              _appTr.text("my_profile"),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: ConstrainedVerticalScrollView(
            child: Container(
              child: Observer(
                builder: (context) => _store.isConnecting
                    ? const Center(
                        child: CircularProgressIndicator(value: null))
                    : Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          getHeaderUi(),
                          getFormUi(),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getHeaderUi() {
    final screenSize = MediaQuery.of(context).size;

    return Container(
      height: screenSize.height * 0.4 - 68,
      width: screenSize.width,
      padding: const EdgeInsets.only(top: 24, bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.darkGreyBackground,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.elliptical(screenSize.width / 2, 72),
          bottomLeft: Radius.elliptical(screenSize.width / 2, 72),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Observer(
            builder: (context) => InkWell(
              child: SizedBox(
                height: 120,
                width: 120,
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: [
                    CircleAvatar(
                      radius: 120,
                      backgroundColor: const Color(0xFFEDEAE6),
                      backgroundImage: () {
                        ImageProvider? imageProvider;

                        try {
                          if (_store.image?.isNotEmpty == true) {
                            imageProvider = FileImage(File(_store.image!));
                          } else if (widget.employee.profilePhoto?.isNotEmpty ==
                              true) {
                            imageProvider = CachedNetworkImageProvider(
                                widget.employee.profilePhoto!);
                          }
                        } catch (e) {
                          debugPrint(e.toString());
                        }

                        return imageProvider;
                      }.call(),
                      child: widget.employee.profilePhoto?.isNotEmpty != true &&
                              _store.image?.isNotEmpty != true
                          ? const Icon(Icons.person, size: 120)
                          : null,
                    ),
                    Align(
                      alignment: AlignmentDirectional.bottomEnd,
                      child: FloatingActionButton(
                        backgroundColor: const Color(0xFF25292E),
                        onPressed: () async {
                          _store.setDidChange(true);

                          Utils.showImagePicker(
                              context,
                              (pickedFile) =>
                                  _store.setImage(pickedFile?.path));
                        },
                        mini: true,
                        heroTag: null,
                        child: const Icon(Icons.settings_outlined,
                            color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              onTap: () async {
                _store.setDidChange(true);

                Utils.showImagePicker(
                    context, (pickedFile) => _store.setImage(pickedFile?.path));
              },
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.employee.name,
          ),
        ],
      ),
    );
  }

  Widget getFormUi() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.only(right: 16, bottom: 24, left: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 32),
            ListTile(
              tileColor: AppColors.greyBackground,
              leading: const SizedBox(
                height: double.maxFinite,
                child: Icon(
                  Icons.phone_android,
                  color: AppColors.accent,
                ),
              ),
              title: Text(_appTr.text("phone_number")),
              subtitle: Text(widget.employee.mobileNumber),
            ),
            const SizedBox(height: 16),
            OutlinedFormField(
              _appTr.text("full_name"),
              _nameController,
              RequiredValidator(context),
              (value) {
                _store.setDidChange(true);

                _model.name = value ?? "";
              },
              (value) => _model.name = value ?? "",
              TextInputAction.next,
              TextInputType.name,
              prefix: const Icon(Icons.person),
            ),
            const SizedBox(height: 16),
            OutlinedFormField(
              _appTr.text("email"),
              _emailController,
              EmailValidator(true, context),
              (value) {
                _store.setDidChange(true);

                _model.email = value ?? "";
              },
              (value) => _model.email = value ?? "",
              TextInputAction.next,
              TextInputType.emailAddress,
              prefix: const Icon(Icons.email),
            ),
            Observer(
              builder: (context) => _store.didChange
                  ? Padding(
                      padding: const EdgeInsets.only(top: 32),
                      child: SizedBox(
                        width: double.maxFinite,
                        child: ElevatedButton(
                          child: Text(_appTr.text("save")),
                          onPressed: () async => sendData(),
                        ),
                      ),
                    )
                  : const SizedBox(height: 16),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendData() async {
    if (_formKey.currentState?.validate() != true) {
      await Utils.showAlert(context, "app_name", "error_inputted_data");

      return;
    }

    _store.setIsConnecting(true);

    _formKey.currentState?.save();

    _model.image = _store.image;

    _model.mobileNumber = widget.employee.mobileNumber;

    final ApiResponse apiResponse =
        await _profileApiService.updateProfile(widget.employee.uid, _model);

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

    final employee = Employee.fromJson(apiResponse.data!);

    await _sessionService.setUser(jsonEncode(apiResponse.data!));

    await _sessionService.setEnableNotifications(employee.enableNotifications);

    await _sessionService.setUid(employee.uid);

    await Utils.showAlert(context, "app_name", "updated_profile");

    Navigator.restorablePushNamedAndRemoveUntil(
        context, Routes.mainScreen, (route) => false,
        arguments: employee.toJson());
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.profileScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();

    super.dispose();
  }
}
