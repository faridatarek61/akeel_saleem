import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/cubit/medical_prescription_states.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/service/medical_prescription_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class MedicalPrescriptionCubit extends Cubit<MedicalPrescriptionStates> {
  final MedicalPrescriptionService medicalPrescriptionService;
  MedicalPrescriptionCubit(this.medicalPrescriptionService) : super(MedicalPrescriptionInitial());

  Future<void> getPrescriptions() async {
    safeEmit(MedicalPrescriptionLoading());

    final result = await medicalPrescriptionService.getPrescriptions();


    result.fold(
          (failure) => safeEmit(MedicalPrescriptionError(failure)),
          (response) => safeEmit(MedicalPrescriptionSuccess(response.data ?? [])),
    );
  }
}