import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/top_doctors_cubit/top_doctors_states.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class TopDoctorsCubit extends Cubit<TopDoctorsStates> {
  final HomeService homeService;
  TopDoctorsCubit(this.homeService) : super(TopDoctorsInitial());

  Future<void> getTopDoctors() async {
    safeEmit(TopDoctorsLoading());

    final result = await homeService.getTopDoctors();


    result.fold(
          (failure) => safeEmit(TopDoctorsError(failure)),
          (response) => safeEmit(TopDoctorsSuccess(response.data ?? [])),
    );
  }
}