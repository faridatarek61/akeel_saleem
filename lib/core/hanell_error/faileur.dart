import 'package:easy_localization/easy_localization.dart';

String get kUnknownMessage => 'unexpectedErrorRetry'.tr();

abstract class Failure {
  final String? _message;
  final int? statusCode;
  const Failure([this._message, this.statusCode]);

  String get message => _message ?? defaultMessage;
  String get defaultMessage;
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message]);
  @override
  String get defaultMessage => 'noInternetConnection'.tr();
}

class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message]);
  @override
  String get defaultMessage => 'timeoutTryAgain'.tr();
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([String? message]) : super(message, 401);
  @override
  String get defaultMessage => 'sessionExpiredLoginAgain'.tr();
}

class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message, 422);
  @override
  String get defaultMessage => '';
}

class ServerFailure extends Failure {
  const ServerFailure([int? code, String? message])
      : super(message, code);
  @override
  String get defaultMessage => 'serverErrorTryLater'.tr();
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message]);
  @override
  String get defaultMessage => 'unexpectedErrorRetry'.tr();
}


extension FailureX on Failure {
  bool get isConnectionIssue =>
      this is NetworkFailure || this is TimeoutFailure;
}