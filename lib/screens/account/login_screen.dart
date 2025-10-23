import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/app.dart';
import 'package:humhum_partner/misc/app_translations.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/misc/restorable_json_model.dart';
import 'package:humhum_partner/misc/utils.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/data/employee.dart';
import 'package:humhum_partner/models/ui/verification_screen_model.dart';
import 'package:humhum_partner/services/account_api_service.dart';
import 'package:humhum_partner/services/firebase_services.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/account/login_screen_state_store.dart';
import 'package:humhum_partner/validators/exact_length_validator.dart';
import 'package:humhum_partner/validators/required_validator.dart';
import 'package:humhum_partner/widgets/generic/outlined_form_field.dart';
import 'package:humhum_partner/widgets/generic/password_outlined_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreen createState() => _LoginScreen();
}

class _LoginScreen extends State<LoginScreen>
    with
        AutomaticKeepAliveClientMixin<LoginScreen>,
        RestorationMixin<LoginScreen> {
  late AppTr _appTr;

  late final _accountApiService = GetIt.instance.get<AccountApiService>();
  late final _firebaseServices = GetIt.instance.get<FirebaseServices>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _formKey = GlobalKey<FormState>();
  final _phoneNumberController = TextEditingController();
  final _passwordController = TextEditingController();

  final _store = RestorableJsonModel<LoginScreenStore>(
      LoginScreenStore(), (json) => LoginScreenStore.fromJson(json));

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return WillPopScope(
      child: Scaffold(
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
              statusBarColor: Theme.of(context).primaryColorDark,
              statusBarBrightness: Theme.of(context).brightness,
              statusBarIconBrightness: Brightness.light),
          child: SafeArea(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                FocusScope.of(context).requestFocus(FocusNode());
              },
              child: Container(
                child: Stack(
                  children: [
                    SvgPicture.asset(
                      "images/dark_background.svg",
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height,
                      fit: BoxFit.cover,
                      color: Colors.black.withOpacity(0.15),
                      colorBlendMode: BlendMode.dstATop,
                    ),
                    getUi(),
                  ],
                ),
              ),
            ),
          ),
        ),
        resizeToAvoidBottomInset: true,
      ),
      onWillPop: () async {
        SystemNavigator.pop(animated: true);

        return false;
      },
    );
  }

  Widget getUi() {
    return Observer(
      builder: (context) => _store.value.isConnecting
          ? const Center(
              child: CircularProgressIndicator(
                value: null,
              ),
            )
          : SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  getHeaderUi(),
                  getLoginUi(),
                ],
              ),
            ),
    );
  }

  Widget getHeaderUi() {
    final screenSize = MediaQuery.of(context).size;

    return Container(
      height: screenSize.height * 0.4 - 40,
      width: screenSize.width,
      padding: const EdgeInsets.only(top: 24, bottom: 16),
      decoration: BoxDecoration(
          color: AppColors.darkGreyBackground,
          borderRadius: BorderRadius.only(
              bottomRight: Radius.elliptical(screenSize.width / 2, 40),
              bottomLeft: Radius.elliptical(screenSize.width / 2, 40))),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset("images/app_logo.svg"),
          const SizedBox(height: 16),
          Text(
            _appTr.text("app_slogan"),
          ),
        ],
      ),
    );
  }

  Widget getLoginUi() {
    return Container(
      padding: const EdgeInsets.only(top: 16, right: 24, bottom: 28, left: 24),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 24),
              child: Text(
                _appTr.text("welcome_to_team"),
              ),
            ),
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
                      (value) => _store.value.setPhoneNumber(value),
                      (value) => _store.value.setPhoneNumber(value),
                      TextInputAction.next,
                      TextInputType.phone,
                      suffix:
                          const Icon(Icons.phone_android, color: Colors.white),
                      maxLength: 9,
                      hideCounterText: true,
                      hintText: _appTr.text("phone_number_placeholder"),
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              width: double.maxFinite,
              child: PasswordOutlinedFormField(
                _appTr.text("password"),
                _passwordController,
                RequiredValidator(context),
                (value) => _store.value.setPassword(value),
                (value) => _store.value.setPassword(value),
                TextInputAction.done,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton(
                child: Text(_appTr.text("login")),
                onPressed: () async => sendForm(),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
                child: Text(_appTr.text("forgot_password_prompt")),
                onPressed: () async => Navigator.restorablePushNamed(
                    context, Routes.forgotPasswordScreen)),
            TextButton.icon(
              icon: const Icon(Icons.translate, color: AppColors.accent),
              label: Text(
                _appTr.text("change_language"),
                style: const TextStyle(
                    color: AppColors.accent,
                    decoration: TextDecoration.underline),
                textAlign: TextAlign.center,
              ),
              onPressed: () async {
                final languageCode = Utils.isCurrentLanguage(Const.arabic, context)
                    ? Const.english
                    : Const.arabic;

                HumHumPartnerApp.changeLanguage(context, languageCode);
              },
            ),
            Text.rich(
              TextSpan(
                text: _appTr.text("terms_acknowledgment"),
                children: [
                  TextSpan(
                    text: _appTr.text("terms_and_conditions"),
                    style: const TextStyle(
                        color: AppColors.accent,
                        decoration: TextDecoration.underline),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => Navigator.restorablePushNamed(
                          context, Routes.termsAndConditionsScreen),
                  ),
                  TextSpan(
                    text: _appTr.text("privacy_policy_acknowledgment"),
                  ),
                  TextSpan(
                    text: _appTr.text("privacy_policy"),
                    style: const TextStyle(
                        color: AppColors.accent,
                        decoration: TextDecoration.underline),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => Navigator.restorablePushNamed(
                          context, Routes.privacyPolicyScreen),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendForm() async {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    _store.value.setIsConnecting(true);

    Data.sessionToken = "";

    final mobileNumber = "966${_store.value.phoneNumber}";

    final token = await _firebaseServices.getToken() ?? "";

    final String deviceId = await _sessionService.getDeviceId();

    final ApiResponse apiResponse = await _accountApiService.login(
        mobileNumber, _store.value.password!, token, deviceId);

    if (apiResponse.error) {
      _store.value.setIsConnecting(false);

      final model = VerificationScreenModel(
          apiAction: ApiActions.verify, mobileNumber: mobileNumber);

      if (apiResponse.code == Codes.unVerifiedMobileNumber) {
        Navigator.restorablePushNamed(context, Routes.smsVerificationScreen,
            arguments: model.toJson());

        return;
      }

      final errorMessage =
          Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
      await Utils.showAlert(context, "app_name", errorMessage);

      return;
    }

    final String? sessionToken = apiResponse.values?[Parameters.sessionToken];

    if (sessionToken?.isNotEmpty != true || apiResponse.data == null) {
      _store.value.setIsConnecting(false);

      await Utils.showAlert(context, "app_name", "error_general");

      return;
    }

    final employee = Employee.fromJson(apiResponse.data!);

    await _sessionService.setSessionToken(sessionToken);

    Data.sessionToken = sessionToken!;

    await _sessionService.setUser(jsonEncode(apiResponse.data!));

    await _sessionService.setEnableNotifications(employee.enableNotifications);

    await _sessionService.setUid(employee.uid);

    Navigator.restorablePushNamedAndRemoveUntil(
        context, Routes.mainScreen, (_) => false,
        arguments: employee.toJson());
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.loginScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_store, Routes.loginScreen);
  }

  @override
  void dispose() {
    _store.dispose();

    _phoneNumberController.dispose();
    _passwordController.dispose();

    super.dispose();
  }
}
