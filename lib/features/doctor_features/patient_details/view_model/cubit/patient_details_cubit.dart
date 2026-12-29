
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view_model/cubit/patient_details_states.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view_model/service/patient_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class PatientDetailsCubit extends Cubit<PatientDetailsStates> {
  final PatientDetailsService patientDetailsService;

  PatientDetailsCubit(this.patientDetailsService)
      : super(PatientDetailsInitial());

  Future<void> getPatientDetails(int id) async {
    safeEmit(PatientDetailsLoading());

    final result = await patientDetailsService.getPatientDetails(id);

    result.fold(
          (failure) => safeEmit(PatientDetailsError(failure)),
          (response) {
        final patient = response.data;
        if (patient == null) {
          safeEmit(PatientDetailsError(const UnknownFailure()));
          return;
        }
        safeEmit(PatientDetailsSuccess(patient));
      },
    );
  }
}