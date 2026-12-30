
import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/dio_client.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/handel_failure.dart';
import 'package:akel_saleem/features/shared_features/auth/login/model/login_data.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:akel_saleem/utils/constants/constant_api.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

abstract class AuthService {
  Future<Either<Failure, ApiResponse<dynamic>>> verifyAccount(
      AuthParameter parameterData,
      );
  Future<Either<Failure, ApiResponse<LoginData>>> login(
    AuthParameter parameterData,
  );
  Future<Either<Failure, ApiResponse<UserModel>>> forgetPassword(
    AuthParameter parameterData,
  );
  Future<Either<Failure, ApiResponse<UserModel>>> checkResetCode(
    AuthParameter parameterData,
  );
  Future<Either<Failure, ApiResponse<UserModel>>> resetPassword(
    AuthParameter parameterData,
  );
  Future<Either<Failure, ApiResponse<UserModel>>> createAccount(
    AuthParameter parameterData,
  );
  Future<Either<Failure, ApiResponse<dynamic>>> logout();
  Future<Either<Failure, ApiResponse<dynamic>>> deleteAccount();
  Future<Either<Failure, ApiResponse<UserModel>>> editProfile(
    AuthParameter parameterData,
  );
}

@Injectable(as: AuthService, env: [AppDataEnv.api])
class AuthApiService implements AuthService {
  final DioClient dioClient;
  AuthApiService(this.dioClient);


  @override
  Future<Either<Failure, ApiResponse<dynamic>>> verifyAccount(
      AuthParameter parameterData,
      ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.verifyAccount,
          data: parameterData.toFormData(),
        );
        return ApiResponse<dynamic>.fromJson(
          res.data,
              (json) => json,
        );
      });

  @override
  Future<Either<Failure, ApiResponse<LoginData>>> login(
    AuthParameter parameterData,
  ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.login,
          data: parameterData.toFormData(),
        );
        return ApiResponse<LoginData>.fromJson(
          res.data,
          (json) => LoginData.fromJson(json),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> forgetPassword(
    AuthParameter parameterData,
  ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.forgetPassword,
          data: parameterData.toFormData(),
        );
        return ApiResponse<UserModel>.fromJson(
          res.data,
          (json) => UserModel.fromJson(json),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> checkResetCode(
    AuthParameter parameterData,
  ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.checkCodeUser,
          data: parameterData.toFormData(),
        );
        return ApiResponse<UserModel>.fromJson(
          res.data,
          (json) => UserModel.fromJson(json),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> resetPassword(
    AuthParameter parameterData,
  ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.resetPassword,
          data: parameterData.toFormData(),
        );
        return ApiResponse<UserModel>.fromJson(
          res.data,
          (json) => UserModel.fromJson(json),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> createAccount(
    AuthParameter parameterData,
  ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.createAccount,
          data: parameterData.toFormData(),
        );
        return ApiResponse<UserModel>.fromJson(
          res.data,
          (json) => UserModel.fromJson(json),
        );
      });

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> logout() =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.logout,
        );
        return ApiResponse<dynamic>.fromJson(
          res.data,
          (json) => json,
        );
      });

  Future<Either<Failure, ApiResponse<dynamic>>> deleteAccount() =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.deleteAccount,
        );
        return ApiResponse<dynamic>.fromJson(
          res.data,
              (json) => json,
        );
      });

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> editProfile(
    AuthParameter parameterData,
  ) =>
      handleFailure(() async {
        final res = await dioClient.postData(
          url: ConstantApi.editProfile,
          data: parameterData.toFormData(),
        );
        return ApiResponse<UserModel>.fromJson(
          res.data,
          (json) => UserModel.fromJson(json as Map<String, dynamic>),
        );
      });
}
