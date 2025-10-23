import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/api/api_response.dart';

import 'api_service.dart';

class OrdersApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> getOngoingOrders(int page, String uid) async {
    try {
      final queryParameters = {
        Parameters.page: "$page",
      };

      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final ApiResponse apiResponse = await _apiService.getRequest(
          Areas.partners, Controllers.orders, ApiActions.getOngoingOrders, queryParameters,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> getPreviousOrders(int page, String uid) async {
    try {
      final queryParameters = {
        Parameters.page: "$page",
      };

      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final ApiResponse apiResponse = await _apiService.getRequest(
          Areas.partners, Controllers.orders, ApiActions.getPreviousOrder, queryParameters,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> getOrderDetails({required String orderId, required String uid}) async {
    try {
      final queryParameters = {
        Parameters.orderId: orderId,
      };

      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final ApiResponse apiResponse = await _apiService.getRequest(
          Areas.partners, Controllers.orders, ApiActions.getOrderDetails, queryParameters,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
