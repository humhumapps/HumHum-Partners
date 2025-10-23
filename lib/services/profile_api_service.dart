import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/compressed_image_multipart_file.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/update_user_model.dart';
import 'package:humhum_partner/services/api_service.dart';

class ProfileApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> getEmployee(
      {required String uid, required String? token}) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final Map<String, String> data = {
        Parameters.token: token ?? "",
      };

      final apiResponse = await _apiService.sendFormRequest(
          Areas.partners, Controllers.profile, ApiActions.getEmployee, data,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> updateProfile(String uid, UpdateUserModel model) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final Map<String, dynamic> jsonMap = model.toJson();

      final data = {Parameters.model: jsonEncode(jsonMap)};

      final files = [
        if (model.image?.isNotEmpty == true)
          CompressedImageMultipartFile(
              keyName: Parameters.profilePhoto, filePath: model.image!),
      ];

      final apiResponse = await _apiService.sendFormRequest(
          Areas.partners, Controllers.profile, ApiActions.updateProfile, data,
          files: files, headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> changeLanguage(
      {required String uid, required String language}) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final Map<String, String> data = {
        Parameters.language: language,
      };

      final apiResponse = await _apiService.sendFormRequest(
          Areas.partners, Controllers.profile, ApiActions.changeLanguage, data,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
