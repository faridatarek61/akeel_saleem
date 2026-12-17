import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_states.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/service/patients_booking_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';



@injectable
class PatientsBookingCubit  extends Cubit<PatientsBookingStates> {
  final PatientsBookingService patientsBookingService;
  PatientsBookingCubit(this.patientsBookingService) : super(PatientsBookingInitial());

  Future<void> getDoctorAppointments() async {
    safeEmit(PatientsBookingLoading());

    final result = await patientsBookingService.getDoctorAppointments();


    result.fold(
          (failure) => safeEmit(PatientsBookingError(failure)),
          (response) => safeEmit(PatientsBookingSuccess(response.data ?? [])),
    );
  }
}