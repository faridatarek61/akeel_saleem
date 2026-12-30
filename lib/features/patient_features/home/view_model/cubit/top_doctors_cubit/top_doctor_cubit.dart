import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/cubit/top_doctors_cubit/top_doctors_states.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../model/doctor_model.dart';

@injectable
class TopDoctorsCubit extends Cubit<TopDoctorsStates> {
  final HomeService homeService;
  TopDoctorsCubit(this.homeService) : super(TopDoctorsInitial());

  final List<DoctorModel> _doctors = [];
  int _page = 1;
  bool _isLoading = false;
  bool _hasMore = true;


  Future<void> getTopDoctors() async {
    safeEmit(TopDoctorsLoading());

    final result = await homeService.getTopDoctors();

    result.fold(
          (failure) => safeEmit(TopDoctorsError(failure)),
          (response) => safeEmit(TopDoctorsSuccess(response.data ?? [])),
    );
  }


  Future<void> getAllDoctors() async {
    if (_isLoading || !_hasMore) return;
    _isLoading = true;

    if (_page == 1) {
      safeEmit(TopDoctorsLoading());
    } else {
      safeEmit(TopDoctorsSuccess(List.of(_doctors), hasMore: true));
    }

    final result = await homeService.getAllDoctors(_page);

    result.fold(
          (failure) => safeEmit(_page == 1
          ? TopDoctorsError(failure)
          : TopDoctorsSuccess(List.of(_doctors),
          hasMore: true, loadMoreFailed: true)),
          (response) {
        final newDoctors = response.data ?? [];
        _doctors.addAll(newDoctors);
        _hasMore = newDoctors.isNotEmpty;
        _page++;
        safeEmit(TopDoctorsSuccess(List.of(_doctors), hasMore: _hasMore));
      },
    );

    _isLoading = false;
  }
}