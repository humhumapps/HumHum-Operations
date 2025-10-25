import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_admin/misc/api_const.dart';
import 'package:humhum_admin/misc/parameters.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:humhum_admin/models/api/data_filters.dart';
import 'package:humhum_admin/services/api_service.dart';

class DataApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> getData(String uid, DataFilters model) async {
    try {
      final headers = {
        Parameters.uidHeader: uid,
      };

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService
          .sendJsonRequest(Areas.operators, Controllers.data, ApiActions.getData, jsonMap, headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> getCaptains({required String uid, required String orderId, required String search}) async {
    try {
      final headers = {
        Parameters.uidHeader: uid,
      };

      final data = {
        Parameters.orderId: orderId,
        Parameters.search: search,
      };

      final apiResponse = await _apiService.getRequest(Areas.operators, Controllers.data, ApiActions.getCaptains, data,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> getChangingCaptains(
      {required String uid, required String orderId, required String search}) async {
    try {
      final headers = {
        Parameters.uidHeader: uid,
      };

      final data = {
        Parameters.orderId: orderId,
        Parameters.search: search,
      };

      final apiResponse = await _apiService
          .getRequest(Areas.operators, Controllers.data, ApiActions.getChangingCaptains, data, headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
