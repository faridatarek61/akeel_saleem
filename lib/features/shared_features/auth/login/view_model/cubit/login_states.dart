import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/shared_features/auth/login/model/login_data.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final ApiResponse<LoginData> response;
  LoginSuccess(this.response);
}

class LoginError extends LoginState {
  final Failure failure;
  LoginError(this.failure);
}
