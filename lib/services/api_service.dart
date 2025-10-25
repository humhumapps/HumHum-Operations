import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/material.dart';
import 'package:humhum_admin/misc/const.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:sprintf/sprintf.dart';

class ApiService {
  ApiService();

  Future<ApiResponse> getRequest(String area, String controller, String action,
      Map<String, String> parameters,
      {Map<String, String>? headers, int? httpTimeOut}) async {
    ApiResponse apiResponse;

    final String path = sprintf("/%s/%s/%s", [area, controller, action]);

    final url = Uri.https(Const.domain, path, parameters);

    try {
      final requestHeaders = {
        "Content-Type": "application/json; charset=UTF-8",
        "Accept": "application/json"
      };

      if (headers != null) requestHeaders.addAll(headers);

      final dio = Dio();
      dio.options.extra['withCredentials'] = true;

      dio.interceptors.add(RetryInterceptor(
        dio: dio,
        retries: 3,
        retryDelays: const [
          Duration(seconds: 1),
          Duration(seconds: 2),
          Duration(seconds: 3),
        ],
      ));

      final Response<dynamic> response = await dio.getUri(url,
          options: Options(
              headers: requestHeaders,
              sendTimeout: (httpTimeOut ?? Const.httpTimeOut) * 1000));

      debugPrint("Status Code: ${response.statusCode}");

      if (response.statusCode != null &&
          response.statusCode! < 300 &&
          response.statusCode! >= 200) {
        apiResponse =
            ApiResponse.fromJson(response.data as Map<String, dynamic>);
      } else {
        apiResponse = ApiResponse();
      }

      apiResponse.httpStatusCode = response.statusCode ?? -1;
    } catch (e, s) {
      apiResponse = ApiResponse();

      if (e is DioError) {
        apiResponse.httpStatusCode = e.response?.statusCode ?? -1;
      }

      debugPrint(e.toString());
    }

    return apiResponse;
  }

  Future<ApiResponse> sendJsonRequest(String area, String controller,
      String action, Map<String, dynamic> jsonMap,
      {Map<String, String>? headers, int? httpTimeOut}) async {
    ApiResponse apiResponse;

    final String url = sprintf(Const.serverUrl, [area, controller, action]);

    try {
      final requestHeaders = {
        "Content-Type": "application/json; charset=UTF-8",
        "Accept": "application/json"
      };

      if (headers != null) requestHeaders.addAll(headers);

      final dio = Dio();
      dio.options.extra['withCredentials'] = true;

      dio.interceptors.add(RetryInterceptor(
        dio: dio,
        retries: 3,
        retryDelays: const [
          Duration(seconds: 1),
          Duration(seconds: 2),
          Duration(seconds: 3),
        ],
      ));

      final Response<dynamic> response = await dio.post(url,
          data: jsonMap,
          options: Options(
              headers: requestHeaders,
              sendTimeout: (httpTimeOut ?? Const.httpTimeOut) * 1000));

      debugPrint("Status Code: ${response.statusCode}");

      if (response.statusCode != null &&
          response.statusCode! < 300 &&
          response.statusCode! >= 200) {
        apiResponse =
            ApiResponse.fromJson(response.data as Map<String, dynamic>);
      } else {
        apiResponse = ApiResponse();
      }

      apiResponse.httpStatusCode = response.statusCode ?? -1;
    } catch (e, s) {
      apiResponse = ApiResponse();

      if (e is DioError) {
        apiResponse.httpStatusCode = e.response?.statusCode ?? -1;
      }

      debugPrint(e.toString());
    }

    return apiResponse;
  }

  Future<ApiResponse> sendFormRequest(
      String area, String controller, String action, Map<String, String> data,
      {Map<String, String>? headers, int? httpTimeOut}) async {
    ApiResponse apiResponse;

    final String url = sprintf(Const.serverUrl, [area, controller, action]);

    try {
      final requestHeaders = {"Accept": "application/json"};

      if (headers != null) requestHeaders.addAll(headers);

      final FormData formData = FormData();

      formData.fields.addAll(data.entries);

      final dio = Dio();
      dio.options.extra['withCredentials'] = true;

      dio.interceptors.add(RetryInterceptor(
        dio: dio,
        retries: 3,
        retryDelays: const [
          Duration(seconds: 1),
          Duration(seconds: 2),
          Duration(seconds: 3),
        ],
      ));

      final Response<dynamic> response = await dio.post(url,
          data: formData,
          options: Options(
              headers: requestHeaders,
              sendTimeout: (httpTimeOut ?? Const.httpTimeOut) * 1000));

      debugPrint("Status Code: ${response.statusCode}");

      if (response.statusCode != null &&
          response.statusCode! < 300 &&
          response.statusCode! >= 200) {
        apiResponse =
            ApiResponse.fromJson(response.data as Map<String, dynamic>);
      } else {
        apiResponse = ApiResponse();
      }

      apiResponse.httpStatusCode = response.statusCode ?? -1;
    } catch (e, s) {
      apiResponse = ApiResponse();

      if (e is DioError) {
        apiResponse.httpStatusCode = e.response?.statusCode ?? -1;
      }

      debugPrint(e.toString());
    }

    return apiResponse;
  }
}
