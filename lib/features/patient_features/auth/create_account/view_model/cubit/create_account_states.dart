import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';

abstract class CreateAccountStates {}

class CreateAccountInitial extends CreateAccountStates {}

class CreateAccountLoading extends CreateAccountStates {}

class CreateAccountSuccess extends CreateAccountStates {
  final ApiResponse<UserModel> response;
  CreateAccountSuccess(this.response);
}

class CreateAccountError extends CreateAccountStates {
  final Failure failure;
  CreateAccountError(this.failure);
}
