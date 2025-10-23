import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/change_mobile_number_model.dart';
import 'package:humhum_partner/models/api/change_password_model.dart';
import 'package:humhum_partner/models/api/device_type.dart';
import 'package:humhum_partner/models/api/forgot_password_model.dart';
import 'package:humhum_partner/models/api/forgot_password_verification_model.dart';
import 'package:humhum_partner/models/api/login_model.dart';
import 'package:humhum_partner/models/api/resend_verification_sms_model.dart';
import 'package:humhum_partner/models/api/verification_model.dart';
import 'package:humhum_partner/services/api_service.dart';

class AccountApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> login(String mobileNumber, String password, String token,
      String deviceId) async {
    try {
      final model = LoginModel(
          mobileNumber: mobileNumber,
          password: password,
          token: token,
          deviceType: getDeviceType()!.index,
          deviceId: deviceId);

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(
          Areas.partners, Controllers.account, ApiActions.logIn, jsonMap);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> resendVerificationSms(
      String mobileNumber, String deviceId) async {
    try {
      final model = ResendVerificationSmsModel(mobileNumber, deviceId);

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(Areas.partners,
          Controllers.account, ApiActions.resendVerificationSms, jsonMap);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> verify(
      String apiAction,
      String mobileNumber,
      String verificationCode,
      String token,
      String deviceId,
      String? uid) async {
    try {
      Map<String, String>? headers;

      if (uid != null) {
        headers = {
          "Authorization": "Bearer ${Data.sessionToken}",
          Parameters.uidHeader: uid,
        };
      }

      final model = VerificationModel(
          mobileNumber: mobileNumber,
          verificationCode: verificationCode,
          token: token,
          deviceType: getDeviceType()!.index,
          deviceId: deviceId);

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(
          Areas.partners, Controllers.account, apiAction, jsonMap,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> forgotPassword(
      String mobileNumber, String deviceId) async {
    try {
      final model =
          ForgotPasswordModel(mobileNumber: mobileNumber, deviceId: deviceId);

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(Areas.partners,
          Controllers.account, ApiActions.forgotPassword, jsonMap);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> forgotPasswordVerification(String mobileNumber,
      String verificationCode, String token, String deviceId) async {
    try {
      final model = ForgotPasswordVerificationModel(
          mobileNumber: mobileNumber,
          verificationCode: verificationCode,
          token: token,
          deviceType: getDeviceType()!.index,
          deviceId: deviceId);

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(Areas.partners,
          Controllers.account, ApiActions.forgotPasswordVerification, jsonMap);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> changePassword(
      String uid, ChangePasswordModel model) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(Areas.partners,
          Controllers.account, ApiActions.changePassword, jsonMap,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> changeMobileNumber(
      String uid, ChangeMobileNumberModel model) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(Areas.partners,
          Controllers.account, ApiActions.changeMobileNumber, jsonMap,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> signOut({required String uid}) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final apiResponse = await _apiService.sendJsonRequest(
          Areas.partners, Controllers.account, ApiActions.signOut, {},
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
