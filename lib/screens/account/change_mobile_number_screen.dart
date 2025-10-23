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
import 'package:humhum_partner/models/api/change_mobile_number_model.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/models/ui/verification_screen_model.dart';
import 'package:humhum_partner/services/account_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/connection_state_store.dart';
import 'package:humhum_partner/validators/exact_length_validator.dart';
import 'package:humhum_partner/widgets/generic/constrained_vertical_scroll_view.dart';
import 'package:humhum_partner/widgets/generic/outlined_form_field.dart';

class ChangeMobileNumberScreen extends StatefulWidget {
  final Employee employee;

  ChangeMobileNumberScreen(Map<String, dynamic> json, {Key? key})
      : employee = Employee.fromJson(json),
        super(key: key);

  @override
  _ChangeMobileNumberScreen createState() => _ChangeMobileNumberScreen();
}

class _ChangeMobileNumberScreen extends State<ChangeMobileNumberScreen>
    with
        AutomaticKeepAliveClientMixin<ChangeMobileNumberScreen>,
        RestorationMixin<ChangeMobileNumberScreen> {
  late AppTr _appTr;

  late final _accountApiService = GetIt.instance.get<AccountApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _formKey = GlobalKey<FormState>();
  final _phoneNumberController = TextEditingController();

  final _store = ConnectionStore(false);
  final _model = ChangeMobileNumberModel();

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
              title: Text(_appTr.text("change_mobile_number")),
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
            context, "app_name", "confirm_mobile_number_change_cancel");

        if (result == ConfirmAction.accept) {
          Navigator.pop(context);
        }

        return false;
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
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                textDirection: TextDirection.ltr,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 21.5, horizontal: 20),
                    decoration: const BoxDecoration(
                      color: AppColors.greyBackground,
                      borderRadius: BorderRadius.all(
                        Radius.circular(4),
                      ),
                    ),
                    child: const Text(
                      "+966",
                      textDirection: TextDirection.ltr,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: OutlinedFormField(
                        _appTr.text("phone_number"),
                        _phoneNumberController,
                        ExactLengthValidator(
                            exactLength: 9,
                            errorMessage: _appTr.text("error_phone_length")),
                        (value) => _model.displayMobileNumber = value ?? "",
                        (value) => _model.displayMobileNumber = value ?? "",
                        TextInputAction.next,
                        TextInputType.phone,
                        suffix: const Icon(Icons.phone_android,
                            color: Colors.white),
                        maxLength: 9,
                        hideCounterText: true,
                        hintText: _appTr.text("phone_number_placeholder"),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                      ),
                    ),
                  )
                ],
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

    _model.mobileNumber = "966${_model.displayMobileNumber}";
    _model.deviceId = await _sessionService.getDeviceId();

    final ApiResponse apiResponse = await _accountApiService.changeMobileNumber(
        widget.employee.uid, _model);

    if (apiResponse.httpStatusCode == HttpStatus.unauthorized) {
      await _sessionService.signOut();

      Navigator.restorablePushNamedAndRemoveUntil(
          context, Routes.loginScreen, (route) => false);

      return;
    }

    if (apiResponse.error) {
      _store.setIsConnecting(false);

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

    final model = VerificationScreenModel(
        apiAction: ApiActions.verifyNewMobileNumber,
        mobileNumber: _model.mobileNumber,
        successMessage: "changed_mobile_number",
        uid: widget.employee.uid);

    Navigator.restorablePushNamed(context, Routes.smsVerificationScreen,
        arguments: model.toJson());
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.changeMobileNumberScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  void dispose() {
    _phoneNumberController.dispose();

    super.dispose();
  }
}
