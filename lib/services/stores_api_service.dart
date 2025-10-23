import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_partner/misc/const.dart';
import 'package:humhum_partner/models/api/api_response.dart';
import 'package:humhum_partner/models/api/branch_availability_model.dart';
import 'package:humhum_partner/models/api/branch_products_model.dart';
import 'package:humhum_partner/models/api/update_branches_availability_model.dart';
import 'package:humhum_partner/services/api_service.dart';

class StoresApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> getBranches(String uid) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final apiResponse = await _apiService.getRequest(
          Areas.partners, Controllers.stores, ApiActions.getBranches, {},
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> updateBranchesAvailability(
      List<BranchAvailabilityModel> branches, String uid) async {
    try {
      final data = UpdateBranchesAvailabilityModel(branches).toJson();

      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final apiResponse = await _apiService.sendJsonRequest(Areas.partners,
          Controllers.stores, ApiActions.updateBranchesAvailability, data,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> getBranchesProducts(String uid) async {
    try {
      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final apiResponse = await _apiService.getRequest(Areas.partners,
          Controllers.stores, ApiActions.getBranchesProducts, {},
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> saveBranchProducts(String branchId,
      List<BranchProductsModel> branchProducts, String uid) async {
    try {
      final data = {
        Parameters.branchId: branchId,
        Parameters.branchProducts: branchProducts,
      };

      final headers = {
        "Authorization": "Bearer ${Data.sessionToken}",
        Parameters.uidHeader: uid,
      };

      final apiResponse = await _apiService.sendJsonRequest(Areas.partners,
          Controllers.stores, ApiActions.saveBranchProducts, data,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
