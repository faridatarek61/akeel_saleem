import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view_model/cubit/create_account_states.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateAccountCubit extends Cubit<CreateAccountStates> {
  final AuthService authService;
  CreateAccountCubit(this.authService) : super(CreateAccountInitial());

  Future<void> CreateAccount({
    required String email,
    required String newPassword,
    required String name,
    required String gender,
  }) async {
    safeEmit(CreateAccountLoading());

    final result = await authService.createAccount(
      AuthParameter.createAccount(
        email: email,
        newPassword: newPassword,
        name: name,
        gender: gender,
        phone: '',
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