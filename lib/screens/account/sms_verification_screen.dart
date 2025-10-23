import 'dart:async';
import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/models/ui/verification_screen_model.dart';
import 'package:humhum_partner/services/account_api_service.dart';
import 'package:humhum_partner/services/firebase_services.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/account/sms_verification_screen_state_store.dart';
import 'package:humhum_partner/validators/exact_length_validator.dart';
import 'package:humhum_partner/widgets/generic/constrained_vertical_scroll_view.dart';
import 'package:humhum_partner/widgets/generic/custom_text_form_field.dart';

class SmsVerificationScreen extends StatefulWidget {
  final VerificationScreenModel model;

  SmsVerificationScreen(Map<String, dynamic> json, {Key? key})
      : model = VerificationScreenModel.fromJson(json),
        super(key: key);

  @override
  _SmsVerificationScreen createState() => _SmsVerificationScreen();
}

class _SmsVerificationScreen extends State<SmsVerificationScreen>
    with AutomaticKeepAliveClientMixin<SmsVerificationScreen>, RestorationMixin<SmsVerificationScreen> {
  late final _controller = TextEditingController();
  late AppTr _appTr;

  late final _accountApiService = GetIt.instance.get<AccountApiService>();
  late final _firebaseServices = GetIt.instance.get<FirebaseServices>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _formKey = GlobalKey<FormState>();
  final _store = SmsVerificationScreenStore();
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    _controller.text = "";
    initializeTimer();
  }

  void initializeTimer() {
    _store.setRemainingTime(Data.appSettings?.smsVerificationResendTime ?? 120);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_store.remainingTime <= 1) {
        _timer.cancel();
      }

      _store.setRemainingTime(_store.remainingTime - 1);
    });
  }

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
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              FocusScope.of(context).requestFocus(FocusNode());
            },
            child: Scaffold(
              appBar: AppBar(
                title: Text(_appTr.text("phone_number_verification")),
                leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
              ),
              body: ConstrainedVerticalScrollView(
                child: Container(
                  color: AppColors.primary,
                  child: Center(
                    child: Container(
                      color: Colors.black,
                      padding: const EdgeInsets.only(right: 16, bottom: 24, left: 16),
                      child: getUi(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      onWillPop: () async {
        if (_store.isConnecting) {
          return false;
        }

        final ConfirmAction? result =
            await Utils.showConfirmationDialog(context, "app_name", "confirm_verification_cancel");

        if (result == ConfirmAction.accept) {
          if (widget.model.uid != null) {
            Navigator.pop(context);
          } else {
            Navigator.restorablePushNamedAndRemoveUntil(context, Routes.loginScreen, (route) => false);
          }
        }

        return false;
      },
    );
  }

  Widget getUi() {
    return Observer(
      builder: (context) => _store.isConnecting
          ? const Center(
              child: CircularProgressIndicator(value: null),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(32),
                  child: Text.rich(
                    TextSpan(
                      text: _appTr.text("sms_verification_confirm"),
                      children: [
                        WidgetSpan(
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text("+${widget.model.mobileNumber}"),
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(height: 1.5, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 150,
                  child: Form(
                    key: _formKey,
                    child: CustomTextFormField(
                      controller: _controller,
                      autofocus: true,
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      maxLength: 4,
                      validator: (value) =>
                          ExactLengthValidator(exactLength: 4, errorMessage: _appTr.text("error_sms_code"))
                              .validate(_controller.text),
                      decoration: const InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                          ),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: AppColors.accent,
                          ),
                        ),
                        errorBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.redAccent,
                          ),
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        counterText: "",
                      ),
                    ).get(),
                  ),
                ),
                const SizedBox(height: 16),
                Text(_appTr.text("activate_code_prompt")),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.maxFinite,
                  child: Observer(
                    builder: (context) => TextButton(
                      onPressed: _store.remainingTime < 1 ? () async => resendVerificationSms() : null,
                      child: Text(_store.remainingTime < 1
                          ? _appTr.text("resend_activation_code")
                          : "${_appTr.text("resend_activation_code_in")} ${formatSeconds(_store.remainingTime)}"),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Spacer(),
                SizedBox(
                  width: double.maxFinite,
                  child: ElevatedButton(child: Text(_appTr.text("submit")), onPressed: () async => sendSmsCode()),
                ),
              ],
            ),
    );
  }

  String formatSeconds(int timeInSecond) {
    int sec = timeInSecond % 60;
    int min = (timeInSecond / 60).floor();
    String minute = min.toString().length <= 1 ? "0$min" : "$min";
    String second = sec.toString().length <= 1 ? "0$sec" : "$sec";
    return "$minute:$second";
  }

  Future<void> resendVerificationSms() async {
    _store.setIsConnecting(true);

    final String deviceId = await _sessionService.getDeviceId();

    final ApiResponse apiResponse = await _accountApiService.resendVerificationSms(widget.model.mobileNumber, deviceId);

    if (apiResponse.error) {
      _store.setIsConnecting(false);

      final String errorMessage = Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";

      await Utils.showAlert(context, "app_name", errorMessage);

      return;
    }

    _timer.cancel();

    initializeTimer();

    _store.setIsConnecting(false);
  }

  Future<void> sendSmsCode() async {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    _store.setIsConnecting(true);

    final token = await _firebaseServices.getToken() ?? "";

    final String deviceId = await _sessionService.getDeviceId();

    final ApiResponse apiResponse = await _accountApiService.verify(
        widget.model.apiAction, widget.model.mobileNumber, _controller.text, token, deviceId, widget.model.uid);

    if (apiResponse.error) {
      _store.setIsConnecting(false);

      final String errorMessage = Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";

      await Utils.showAlert(context, "app_name", errorMessage);

      return;
    }

    final String? sessionToken = apiResponse.values?[Parameters.sessionToken];

    if (sessionToken?.isNotEmpty != true || apiResponse.data == null) {
      _store.setIsConnecting(false);

      await Utils.showAlert(context, "app_name", "error_general");

      return;
    }

    final employee = Employee.fromJson(apiResponse.data!);

    await _sessionService.setSessionToken(sessionToken);

    Data.sessionToken = sessionToken!;

    await _sessionService.setUser(jsonEncode(apiResponse.data!));

    await _sessionService.setEnableNotifications(employee.enableNotifications);

    await _sessionService.setUid(employee.uid);

    if (widget.model.successMessage != null) {
      await Utils.showAlert(context, "app_name", widget.model.successMessage!);
    }

    Navigator.restorablePushNamedAndRemoveUntil(context, Routes.mainScreen, (_) => false, arguments: employee.toJson());
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.smsVerificationScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }
}
