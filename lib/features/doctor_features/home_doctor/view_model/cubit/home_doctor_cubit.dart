import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/model/doctor_home_model.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/cubit/home_doctor_states.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/view_model/service/home_doctor_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeDoctorCubit extends Cubit<HomeDoctorStates> {
  final HomeDoctorService homeDoctorService;

  HomeDoctorCubit(this.homeDoctorService) : super(HomeDoctorInitial());

  Future<void> getDoctorHomeData() async {
    safeEmit(HomeDoctorLoading());

    final result = await homeDoctorService.getDoctorHomeData();

    result.fold(
      (failure) => safeEmit(HomeDoctorError(failure)),
      (response) => safeEmit(
        HomeDoctorSuccess(response.data ?? const DoctorHomeModel()),
      ),
    );
  }
}
