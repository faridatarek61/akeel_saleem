import 'package:akel_saleem/core/hanell_error/safe_emit.dart';
import 'package:akel_saleem/features/patient_features/home/view_model/service/home_service.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AppointmentCubit extends Cubit<AppointmentStates> {
  final HomeService homeService;
 // final PatientsBookingService patientsBookingService;
  AppointmentCubit(this.homeService,  /*this.patientsBookingService*/ ) : super(AppointmentInitial());

  Future<void> getAppointments() async {
    safeEmit(AppointmentLoading());

    final result = await homeService.getAppointments();


    result.fold(
          (failure) => safeEmit(AppointmentError(failure)),
          (response) => safeEmit(AppointmentSuccess(response.data ?? [])),
    );
  }


/*
  Future<void> getDoctorAppointments() async {
    safeEmit(AppointmentLoading());

    final result = await patientsBookingService.getDoctorAppointments();

    result.fold(
          (failure) => safeEmit(AppointmentError(failure)),
          (response) => safeEmit(AppointmentSuccess(response.data ?? [])),
    );
  }
*/


}