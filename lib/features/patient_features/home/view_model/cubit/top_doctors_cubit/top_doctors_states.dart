import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';

abstract class TopDoctorsStates {}

class TopDoctorsInitial extends TopDoctorsStates {}

class TopDoctorsLoading extends TopDoctorsStates {}

class TopDoctorsError extends TopDoctorsStates {
  final Failure failure;
  TopDoctorsError(this.failure);
}

class TopDoctorsSuccess extends TopDoctorsStates {
  final List<DoctorModel> doctors;
  final bool hasMore;
  final bool loadMoreFailed;

  TopDoctorsSuccess(
      this.doctors, {
        this.hasMore = false,
        this.loadMoreFailed = false,
      });
}