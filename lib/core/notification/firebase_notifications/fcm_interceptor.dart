import 'package:akel_saleem/core/notification/firebase_notifications/notification_service.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:dio/dio.dart';





import 'package:dio/dio.dart';

class FcmInterceptor extends Interceptor {

  static const _paths = [
    ConstantApi.login,
    ConstantApi.createAccount,
    ConstantApi.DoctorRegister,
    ConstantApi.resetPassword,
    ConstantApi.forgetPassword  ,
    ConstantApi.deleteAccount,
    ConstantApi.logout,
  ];

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    if (_paths.any(options.path.endsWith)) {
      final id = await NotificationService.getFcmId();

      if (id != null) {
        final data = options.data;

        if (data is FormData) {
          data.fields.add(MapEntry('fcm_token', id));
        } else if (data == null || data is Map) {
          options.data = <String, dynamic>{
            ...?(data as Map?),
            'fcm_token': id,
          };
        }
      }
    }

    handler.next(options);
  }
}