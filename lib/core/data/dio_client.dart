import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/core/notification/firebase_notifications/fcm_interceptor.dart' ;
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../main.dart';

@injectable
class DioClient {
  final Dio dio;

  DioClient(this.dio) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Lang'] = lang;

          final token = TokenStorage.token;

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },
        onError: (e, handler) async {
          if (e.response?.statusCode == 401) {
            await TokenStorage.clear();
          }

          handler.next(e);
        },
      ),
    );
    dio.interceptors.add(FcmInterceptor());
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => debugPrint(obj.toString()),
      ),
    );
  }

  static String get lang =>
      navigatorKey.currentContext?.locale.languageCode ?? 'ar';

  Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    return await dio.get(
      url,
      queryParameters: query,
      options: options,
    );
  }

  Future<Response> postData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    return await dio.post(
      url,
      data: data,
      queryParameters: query,
      options: options,
    );
  }

  Future<Response> putData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    return await dio.put(
      url,
      data: data,
      queryParameters: query,
      options: options,
    );
  }

  Future<Response> deleteData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    return await dio.delete(
      url,
      data: data,
      queryParameters: query,
      options: options,
    );
  }
}
