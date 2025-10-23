import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/compressed_image_multipart_file.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/services/api_service.dart';

class TechnicalSupportApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> sendSupportImageMessage(
      {required String filePath, required String uid}) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final files = [
        CompressedImageMultipartFile(
            keyName: Parameters.image, filePath: filePath),
      ];

      final ApiResponse apiResponse = await _apiService.sendFormRequest(
          Areas.partners,
          Controllers.technicalSupport,
          ApiActions.sendSupportChatImageMessage,
          {},
          headers: headers,
          files: files);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
