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
import 'package:humhum_partner/services/account_api_service.dart';
import 'package:humhum_partner/services/session_service.dart';
import 'package:humhum_partner/stores/account/forgot_password_screen_state_store.dart';
import 'package:humhum_partner/validators/exact_length_validator.dart';
import 'package:humhum_partner/widgets/generic/outlined_form_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  _ForgotPasswordScreen createState() => _ForgotPasswordScreen();
}

class _ForgotPasswordScreen extends State<ForgotPasswordScreen>
    with
        AutomaticKeepAliveClientMixin<ForgotPasswordScreen>,
        RestorationMixin<ForgotPasswordScreen> {
  late AppTr _appTr;

  late final _accountApiService = GetIt.instance.get<AccountApiService>();
  late final _sessionService = GetIt.instance.get<SessionService>();

  final _formKey = GlobalKey<FormState>();
  final _phoneNumberController = TextEditingController();

  final _store = ForgotPasswordScreenStore();

  @override
  Widget build(BuildContext context) {
    super.build(context);

    _appTr = AppTr.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).primaryColor,
          statusBarBrightness: Theme.of(context).brightness,
          statusBarIconBrightness: Brightness.light),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(_appTr.text("forgot_password")),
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
              child: getUi(),
            ),
          ),
          resizeToAvoidBottomInset: true,
        ),
      ),
    );
  }

  Widget getUi() {
    return Observer(
      builder: (context) => _store.isConnecting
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
                _appTr.text("forgot_password_hint"),
                textAlign: TextAlign.center,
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
                      (value) => _store.setPhoneNumber(value),
                      (value) => _store.setPhoneNumber(value),
                      TextInputAction.done,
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
            const SizedBox(height: 24),
            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton(
                child: Text(_appTr.text("submit")),
                onPressed: () async => sendForm(),
              ),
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

    _store.setIsConnecting(true);

    final mobileNumber = "966${_store.phoneNumber}";

    final String deviceId = await _sessionService.getDeviceId();

    final ApiResponse apiResponse =
        await _accountApiService.forgotPassword(mobileNumber, deviceId);

    if (apiResponse.error) {
      final errorMessage =
          Utils.getErrorMessages(apiResponse).firstOrNull ?? "error_general";
      await Utils.showAlert(context, "app_name", errorMessage);

      return;
    }

    Navigator.restorablePushNamed(
        context, Routes.forgotPasswordVerificationScreen,
        arguments: mobileNumber);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.forgotPasswordScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  void dispose() {
    _phoneNumberController.dispose();

    super.dispose();
  }
}
