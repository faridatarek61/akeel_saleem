
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

enum VerifyAccountStatus { initial, loading, verified, resent, error }

class VerifyAccountState {
  final VerifyAccountStatus status;
  final String? message;

  const VerifyAccountState({
    this.status = VerifyAccountStatus.initial,
    this.message,
  });

  bool get isLoading => status == VerifyAccountStatus.loading;
}

@injectable
class VerifyAccountCubit extends Cubit<VerifyAccountState> {
  final AuthService authService;
  VerifyAccountCubit(this.authService) : super(const VerifyAccountState());

  Future<void> verify({
    required String countryCode,
    required String mobile,
    required String code,
  }) async {
    safeEmit(const VerifyAccountState(status: VerifyAccountStatus.loading));

    final result = await authService.verifyAccount(
      AuthParameter.verifyAccount(
        countryCode: countryCode,
        mobile: mobile,
        verificationCode: code,
      ),
    );

    result.fold(
          (failure) => safeEmit(VerifyAccountState(
        status: VerifyAccountStatus.error,
        message: failure.message,
      )),
          (response) => safeEmit(VerifyAccountState(
        status: VerifyAccountStatus.verified,
        message: response.message,
      )),
    );
  }
}