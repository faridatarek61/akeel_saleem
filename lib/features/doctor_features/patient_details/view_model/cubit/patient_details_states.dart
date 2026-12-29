import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';

abstract class PatientDetailsStates {}

class PatientDetailsInitial extends PatientDetailsStates {}

class PatientDetailsLoading extends PatientDetailsStates {}

class PatientDetailsSuccess extends PatientDetailsStates {
  final PatientDetailsModel patient;
  PatientDetailsSuccess(this.patient);
}

class PatientDetailsError extends PatientDetailsStates {
  final Failure failure;
  PatientDetailsError(this.failure);
}
