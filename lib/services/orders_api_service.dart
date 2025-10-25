import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_admin/misc/api_const.dart';
import 'package:humhum_admin/misc/parameters.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:humhum_admin/models/api/orders/transfer_order_model.dart';
import 'package:humhum_admin/services/api_service.dart';

class OrdersApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> sendOrder(String uid, TransferOrderModel model) async {
    try {
      final headers = {
        Parameters.uidHeader: uid,
      };

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(
          Areas.operators, Controllers.orders, ApiActions.sendOrder, jsonMap,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> transferOrder(
      String uid, TransferOrderModel model) async {
    try {
      final headers = {
        Parameters.uidHeader: uid,
      };

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(Areas.operators,
          Controllers.orders, ApiActions.transferOrder, jsonMap,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> changeCaptain(String uid, TransferOrderModel model) async {
    try {
      final headers = {
        Parameters.uidHeader: uid,
      };

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(
          Areas.operators, Controllers.orders, ApiActions.changeCaptain, jsonMap,
          headers: headers);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
