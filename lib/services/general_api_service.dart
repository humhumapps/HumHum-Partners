import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/app_settings.dart';
import 'package:humhum_partner/services/api_service.dart';

class GeneralApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<AppSettings?> getAppSettings() async {
    final ApiResponse apiResponse = await _apiService.getRequest(
        Areas.partners, Controllers.general, ApiActions.getSettings, {});

    if (apiResponse.data != null) {
      final appSettings = AppSettings.fromJson(apiResponse.data!);

      return appSettings;
    }

    return null;
  }
}
