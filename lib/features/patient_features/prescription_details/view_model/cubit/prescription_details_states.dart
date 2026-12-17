import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';

abstract class PrescriptionDetailsStates {}

class PrescriptionDetailsInitial extends PrescriptionDetailsStates {}

class PrescriptionDetailsLoading extends PrescriptionDetailsStates {}

class PrescriptionDetailsSuccess extends PrescriptionDetailsStates {
  final PrescriptionModel prescription;
  PrescriptionDetailsSuccess(this.prescription);
}

class PrescriptionDetailsError extends PrescriptionDetailsStates {
  final Failure failure;
  PrescriptionDetailsError(this.failure);
}