import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_admin/misc/api_const.dart';
import 'package:humhum_admin/misc/parameters.dart';
import 'package:humhum_admin/models/api/account/login_model.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:humhum_admin/services/api_service.dart';

class AccountApiService {
  late final _apiService = GetIt.instance.get<ApiService>();

  Future<ApiResponse> login(String email, String password) async {
    try {
      final model = LoginModel(email: email, password: password);

      final Map<String, dynamic> jsonMap = model.toJson();

      final apiResponse = await _apiService.sendJsonRequest(
          Areas.operators, Controllers.account, ApiActions.logIn, jsonMap);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }

  Future<ApiResponse> getAdmin(
      {required String uid, required String? token}) async {
    try {
      final headers = {
        Parameters.uidHeader: uid,
      };

      final Map<String, String> data = {
        Parameters.token: token ?? "",
      };

      final apiResponse = await _apiService.sendFormRequest(
          Areas.operators, Controllers.account, ApiActions.getAdmin, data,
          headers: headers, httpTimeOut: 5);

      return apiResponse;
    } catch (e) {
      debugPrint(e.toString());
    }

    return ApiResponse();
  }
}
