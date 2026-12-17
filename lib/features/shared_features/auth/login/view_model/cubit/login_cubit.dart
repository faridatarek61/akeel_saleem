import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/shared_features/auth/auth_service.dart';
import 'package:akel_saleem/features/shared_features/auth/login/view_model/cubit/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final AuthService authService;
  LoginCubit(this.authService) : super(LoginInitial());

  Future<void> login(String email, String password, {String? fcmId}) async {
    safeEmit(LoginLoading());

    final result = await authService.login(
      AuthParameter.login(email: email, password: password, fcmId: fcmId),
    );


    result.fold(
      (failure) => safeEmit(LoginError(failure)),
      (response) => safeEmit(LoginSuccess(response)),
    );
  }
  void reset() {
    if (!isClosed) emit(LoginInitial());
  }
}
