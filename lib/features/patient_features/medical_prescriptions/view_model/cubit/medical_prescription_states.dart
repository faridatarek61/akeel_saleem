import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';

abstract class MedicalPrescriptionStates {}
class MedicalPrescriptionInitial extends MedicalPrescriptionStates{}
class MedicalPrescriptionLoading extends MedicalPrescriptionStates{}
class MedicalPrescriptionSuccess extends MedicalPrescriptionStates{
  final List<PrescriptionModel> prescriptions;
  MedicalPrescriptionSuccess(this.prescriptions);
}
class MedicalPrescriptionError extends MedicalPrescriptionStates{
  final Failure failure;
  MedicalPrescriptionError(this.failure);
}

