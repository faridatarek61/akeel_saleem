


import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:dio/dio.dart';

Failure mapDioError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutFailure();

    case DioExceptionType.connectionError:
      return const NetworkFailure();

    case DioExceptionType.badResponse:
      return _fromResponse(e.response);

    default:
      return const UnknownFailure();
  }
}

Failure _fromResponse(Response? res) {
  final code = res?.statusCode;
  final data = res?.data;

  final serverMsg = (data is Map &&
      data['message'] is String &&
      (data['message'] as String).trim().isNotEmpty)
      ? (data['message'] as String).trim()
      : null;

  if (code == 401) return UnauthorizedFailure(serverMsg);
  if (code == 422 || code == 400) {
    return serverMsg != null ? ValidationFailure(serverMsg) : const UnknownFailure();
  }
  if (code != null && code >= 500) return ServerFailure(code, serverMsg);

  return serverMsg != null ? ValidationFailure(serverMsg) : const UnknownFailure();
}