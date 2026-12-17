
import 'package:akel_saleem/core/hanell_error/faileur.dart';
import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/cubit/prescription_details_states.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/service/prescription_details_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class PrescriptionDetailsCubit extends Cubit<PrescriptionDetailsStates> {
  final PrescriptionDetailsService prescriptionDetailsService;

  PrescriptionDetailsCubit(this.prescriptionDetailsService)
      : super(PrescriptionDetailsInitial());

  Future<void> getPrescriptionDetails(int id) async {
    safeEmit(PrescriptionDetailsLoading());

    final result = await prescriptionDetailsService.getPrescriptionDetails(id);

    result.fold(
          (failure) => safeEmit(PrescriptionDetailsError(failure)),
          (response) {
        final prescription = response.data;
        if (prescription == null) {
          safeEmit(PrescriptionDetailsError(const UnknownFailure()));
          return;
        }
        safeEmit(PrescriptionDetailsSuccess(prescription));
      },
    );
  }
}
