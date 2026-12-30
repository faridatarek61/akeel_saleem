import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/core/notification/firebase_notifications/notification_service.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_states.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateAccountCubit extends Cubit<CreateAccountStates> {
  final AuthService authService;
  CreateAccountCubit(this.authService) : super(CreateAccountInitial());

  Future<void> CreateAccount({
    required String name,
    required String email,
    required String countryCode,
    required String mobile,
    required String gender,
    required String birthDate,
    required String password,
    required String passwordConfirmation,
    required bool termsAccepted,
    String fcmId = '',
  }) async {
    safeEmit(CreateAccountLoading());

    final resolvedFcmId =
        fcmId.isNotEmpty ? fcmId : (await NotificationService.getFcmId() ?? '');

    final result = await authService.createAccount(
      AuthParameter.createAccount(
        name: name,
        email: email,
        countryCode: countryCode,
        mobile: mobile,
        gender: gender,
        birthDate: birthDate,
        password: password,
        passwordConfirmation: passwordConfirmation,
        termsAccepted: termsAccepted,
        fcmId: resolvedFcmId,
      ),
    );

    result.fold(
      (failure) => safeEmit(CreateAccountError(failure)),
      (response) => safeEmit(CreateAccountSuccess(response)),
    );
  }

  void reset() {
    if (!isClosed) emit(CreateAccountInitial());
  }
}