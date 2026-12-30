import 'package:akel_saleem/core/data/api_response.dart';
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/mock_data/patient_mock_data_source.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:akel_saleem/features/shared_features/auth/login/model/login_data.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthService, env: [AppDataEnv.mock])
class AuthMockService implements AuthService {
  final PatientMockDataSource _data;

  AuthMockService(this._data);

  @override
  Future<Either<Failure, ApiResponse<LoginData>>> login(
    AuthParameter parameterData,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final email = (parameterData.email ?? parameterData.username ?? '').trim();
    final password = parameterData.password ?? '';

    if (email.isEmpty || password.isEmpty) {
      return Left(ValidationFailure('enterUserName'.tr()));
    }

    final loginData = _data.login(email: email, password: password);
    if (loginData == null) {
      return const Left(UnauthorizedFailure('كلمة المرور غير صحيحة'));
    }

    return Right(
      ApiResponse<LoginData>(
        status: 'Success',
        message: 'Mock login success',
        data: loginData,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> forgetPassword(
    AuthParameter parameterData,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final email = (parameterData.email ?? '').trim();
    if (email.isEmpty) {
      return Left(ValidationFailure('forgot_password.email_number_hint'.tr()));
    }

    return Right(
      ApiResponse<UserModel>(
        status: 'Success',
        message: 'Mock verification code sent',
        data: _data.currentUser,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> checkResetCode(
    AuthParameter parameterData,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final code = (parameterData.code ?? '').trim();
    if (code.length != 4) {
      return Left(ValidationFailure('invalidVerificationCode'.tr()));
    }

    return Right(
      ApiResponse<UserModel>(
        status: 'Success',
        message: 'Mock verification code verified',
        data: _data.currentUser,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> resetPassword(
    AuthParameter parameterData,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final newPassword = parameterData.newPassword ?? '';
    final confirmPassword = parameterData.confirmPassword ?? '';

    if (newPassword.isEmpty || newPassword != confirmPassword) {
      return Left(ValidationFailure('passwordChangeFailed'.tr()));
    }

    final updated = _data.resetUserPassword(
      email: parameterData.email ?? '',
      newPassword: newPassword,
    );

    return Right(
      ApiResponse<UserModel>(
        status: 'Success',
        message: 'passwordChanged'.tr(),
        data: updated,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> createAccount(
    AuthParameter parameterData,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final user = _data.register(
      name: parameterData.name ?? '',
      email: parameterData.email ?? '',
      password: parameterData.password ?? parameterData.newPassword ?? '',
      phone: parameterData.mobile ?? parameterData.phone ?? '',
    );

    return Right(
      ApiResponse<UserModel>(
        status: 'Success',
        message: 'Mock account created successfully',
        data: user,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> logout() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return Right(
      ApiResponse<dynamic>(
        status: 'Success',
        message: 'Mock logout success',
        data: true,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<UserModel>>> editProfile(
    AuthParameter parameterData,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final updated = _data.updateProfile(
      name: parameterData.name,
      email: parameterData.email,
      phone: parameterData.phone,
      newPassword: parameterData.newPassword,
    );

    return Right(
      ApiResponse<UserModel>(
        status: 'Success',
        message: 'saveChanges'.tr(),
        data: updated,
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> deleteAccount() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return Right(
      ApiResponse<dynamic>(
        status: 'Success',
        message: 'Mock logout success',
        data: true,
      ),
    );
  }


  @override
  Future<Either<Failure, ApiResponse<dynamic>>> verifyAccount(AuthParameter parameterData) {
    // TODO: implement verifyAccount
    throw UnimplementedError();
  }
}
