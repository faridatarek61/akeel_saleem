import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view_model/cubit/doctor_register_states.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view_model/service/doctor_register_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class DoctorRegisterCubit extends Cubit<DoctorRegisterStates> {
  final DoctorRegisterService doctorRegisterService;

  DoctorRegisterCubit(this.doctorRegisterService)
      : super(DoctorRegisterInitial());


  AuthParameter params = const AuthParameter.empty();

  void saveParams(AuthParameter newParams) => params = newParams;


  Future<void> register() async {
    safeEmit(DoctorRegisterLoading());

    final result = await doctorRegisterService.register(params);

    result.fold(
          (failure) => safeEmit(DoctorRegisterError(failure)),
          (_) => safeEmit(DoctorRegisterSuccess()),
    );
  }

  Future<void> verifyEmail(String code) async {
    safeEmit(DoctorRegisterLoading());

    final result = await doctorRegisterService.verifyEmail(
      AuthParameter.verifyEmail(email: params.email ?? '', code: code),
    );

    result.fold(
          (failure) => safeEmit(DoctorRegisterError(failure)),
          (_) => safeEmit(DoctorEmailVerified()),
    );
  }

  Future<void> resendCode() async {
    final result = await doctorRegisterService.resendCode(
      AuthParameter.resendCode(email: params.email ?? ''),
    );

    result.fold(
          (failure) => safeEmit(DoctorRegisterError(failure)),
          (_) => safeEmit(DoctorCodeResent()),
    );
  }
}