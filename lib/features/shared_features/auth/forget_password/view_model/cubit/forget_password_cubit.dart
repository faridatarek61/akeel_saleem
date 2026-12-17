import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:akel_saleem/features/shared_features/auth/forget_password/view_model/cubit/forget_password_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final AuthService authService;

  ForgotPasswordCubit(this.authService) : super(const ForgotPasswordState());

  Future<bool> forgotPassword(String email) async {
    safeEmit(const ForgotPasswordState(status: ForgotPasswordStatus.loading));

    final result = await authService.forgetPassword(
      AuthParameter.forgetPassword(email: email),
    );

    return result.fold(
      (failure) {
        safeEmit(
          ForgotPasswordState(
            status: ForgotPasswordStatus.error,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (response) {
        safeEmit(
          ForgotPasswordState(
            status: ForgotPasswordStatus.success,
            successMessage: response.message,
          ),
        );
        return true;
      },
    );
  }

  Future<bool> checkResetCode({
    required String email,
    required String code,
  }) async {
    safeEmit(const ForgotPasswordState(status: ForgotPasswordStatus.loading));

    final result = await authService.checkResetCode(
      AuthParameter.resetCode(email: email, code: code),
    );

    return result.fold(
      (failure) {
        safeEmit(
          ForgotPasswordState(
            status: ForgotPasswordStatus.error,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (response) {
        safeEmit(
          ForgotPasswordState(
            status: ForgotPasswordStatus.success,
            successMessage: response.message,
          ),
        );
        return true;
      },
    );
  }

  Future<bool> resetPassword({
    required String email,
    required String code,
    required String newPassword,
    required String passwordConfirmation,
  }) async {
    safeEmit(const ForgotPasswordState(status: ForgotPasswordStatus.loading));

    final result = await authService.resetPassword(
      AuthParameter.resetPassword(
        email: email,
        code: code,
        newPassword: newPassword,
        confirmPassword: passwordConfirmation,
      ),
    );

    return result.fold(
      (failure) {
        safeEmit(
          ForgotPasswordState(
            status: ForgotPasswordStatus.error,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (response) {
        safeEmit(
          ForgotPasswordState(
            status: ForgotPasswordStatus.success,
            successMessage: response.message,
          ),
        );
        return true;
      },
    );
  }

  void resetState() {
    safeEmit(const ForgotPasswordState());
  }
}
