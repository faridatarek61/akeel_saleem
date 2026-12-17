import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/home_doctor/model/doctor_home_model.dart';

abstract class HomeDoctorStates {}

class HomeDoctorInitial extends HomeDoctorStates {}

class HomeDoctorLoading extends HomeDoctorStates {}

class HomeDoctorSuccess extends HomeDoctorStates {
  final DoctorHomeModel homeData;

  HomeDoctorSuccess(this.homeData);
}

class HomeDoctorError extends HomeDoctorStates {
  final Failure failure;

  HomeDoctorError(this.failure);
}
