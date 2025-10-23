import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/change_password_model.dart';
import 'package:humhum_partner/models/ui/change_password_screen_model.dart';
import 'package:humhum_partner/services/account_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/connection_state_store.dart';
import 'package:humhum_partner/validators/password_equality_validator.dart';
import 'package:humhum_partner/validators/password_validator.dart';
import 'package:humhum_partner/widgets/generic/constrained_vertical_scroll_view.dart';
import 'package:humhum_partner/widgets/generic/password_outlined_form_field.dart';

class ChangePasswordScreen extends StatefulWidget {
  final ChangePasswordScreenModel model;

  ChangePasswordScreen(Map<String, dynamic> json, {Key? key})
      : model = ChangePasswordScreenModel.fromJson(json),
        super(key: key);

  @override
  _ChangePasswordScreen createState() => _ChangePasswordScreen();
}

class _ChangePasswordScreen extends State<ChangePasswordScreen>
    with
        AutomaticKeepAliveClientMixin<ChangePasswordScreen>,
        RestorationMixin<ChangePasswordScreen> {
  late AppTr _appTr;

  late final _accountApiService = GetIt.instance.get<AccountApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final FocusNode confirmPasswordFieldFocusNode = FocusNode();

  final _store = ConnectionStore(false);
  final _model = ChangePasswordModel();

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return WillPopScope(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
            statusBarColor: Theme.of(context).primaryColor,
            statusBarBrightness: Theme.of(context).brightness,
            statusBarIconBrightness: Brightness.light),
        child: SafeArea(
          child: Scaffold(
            appBar: AppBar(
              title: Text(_appTr.text("change_password")),
              leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () => Navigator.pop(context)),
            ),
            body: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                FocusScope.of(context).requestFocus(FocusNode());
              },
              child: Container(
                child: Observer(
                  builder: (context) => _store.isConnecting
                      ? const Center(
                          child: CircularProgressIndicator(value: null))
                      : getUi(),
                ),
              ),
            ),
            resizeToAvoidBottomInset: true,
          ),
        ),
      ),
      onWillPop: () async {
        if (_store.isConnecting) {
          return false;
        }

        final ConfirmAction? result = await Utils.showConfirmationDialog(
            context, "app_name", "confirm_password_change_cancel");

        if (result != ConfirmAction.accept) {
          return false;
        }

        if (widget.model.goToMainScreen) {
          Navigator.restorablePushNamedAndRemoveUntil(
              context, Routes.mainScreen, (_) => false,
              arguments: widget.model.employee.toJson());

          return false;
        }

        return true;
      },
    );
  }

  Widget getUi() {
    return ConstrainedVerticalScrollView(
      child: Form(
        key: _formKey,
        child: Padding(
          padding:
              const EdgeInsets.only(top: 32, right: 16, bottom: 24, left: 16),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: double.maxFinite,
                child: PasswordOutlinedFormField(
                  _appTr.text("new_password"),
                  _passwordController,
                  PasswordValidator(true, 6, 16, true, context),
                  (value) => _model.password = value ?? "",
                  (value) => _model.password = value ?? "",
                  TextInputAction.next,
                  nextWidgetFocusNode: confirmPasswordFieldFocusNode,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.maxFinite,
                child: PasswordOutlinedFormField(
                  _appTr.text("confirm_new_password"),
                  _confirmPasswordController,
                  PasswordEqualityValidator(
                      true, () => _model.password, context),
                  (value) => _model.passwordConfirmation = value ?? "",
                  (value) => _model.passwordConfirmation = value ?? "",
                  TextInputAction.done,
                  focusNode: confirmPasswordFieldFocusNode,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.maxFinite,
                child: ElevatedButton(
                  child: Text(_appTr.text("save")),
                  onPressed: () async => sendData(),
                ),
              )
            ],
          ),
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

    final ApiResponse apiResponse = await _accountApiService.changePassword(
        widget.model.employee.uid, _model);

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

    _store.setIsConnecting(false);

    await Utils.showAlert(context, "app_name", "changed_password");

    Navigator.restorablePushNamedAndRemoveUntil(
        context, Routes.mainScreen, (_) => false,
        arguments: widget.model.employee.toJson());
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.changePasswordScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  void dispose() {
    confirmPasswordFieldFocusNode.dispose();

    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }
}
